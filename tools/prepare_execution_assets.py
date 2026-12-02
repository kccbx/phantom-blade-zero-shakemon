"""Prepare the supplied seal mesh, textures and paired execution for the UE runtime."""
import argparse
import bisect
import json
import math
import struct
import zipfile
from pathlib import Path


class Glb:
    def __init__(self, data):
        magic, version, size = struct.unpack_from("<4sII", data)
        if magic != b"glTF" or version != 2 or size != len(data):
            raise ValueError("Expected a complete glTF 2 binary")
        json_size, kind = struct.unpack_from("<I4s", data, 12)
        if kind != b"JSON":
            raise ValueError("Missing glTF JSON chunk")
        self.doc = json.loads(data[20:20 + json_size])
        offset = 20 + json_size
        bin_size, kind = struct.unpack_from("<I4s", data, offset)
        self.bin = memoryview(data)[offset + 8:]
        if kind != b"BIN\0" or bin_size != len(self.bin):
            raise ValueError("Invalid glTF binary data")

    def values(self, index):
        a = self.doc["accessors"][index]
        v = self.doc["bufferViews"][a["bufferView"]]
        if v["buffer"] != 0 or "sparse" in a or a.get("normalized"):
            raise ValueError("Unsupported accessor layout")
        count = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[a["type"]]
        item = struct.Struct("<" + {5126: "f", 5125: "I", 5123: "H", 5121: "B"}[a["componentType"]] * count)
        start = a.get("byteOffset", 0)
        stride = v.get("byteStride", item.size)
        if stride < item.size or start + (a["count"] - 1) * stride + item.size > v["byteLength"]:
            raise ValueError("Accessor extends beyond its buffer view")
        start += v.get("byteOffset", 0)
        return [item.unpack_from(self.bin, start + i * stride) for i in range(a["count"])]


def direction(v):
    return [-v[2], v[0], v[1]]


def position(v):
    return [round(100 * n, 5) for n in direction(v)]


def rotation(q):
    # glTF +Y up, -Z forward to UE +Z up, +X forward. A rotation axis
    # changes sign under this reflection, and the quaternion scalar does not.
    return [round(n, 8) for n in (q[2], -q[0], -q[1], q[3])]


def scale(v):
    return [round(n, 7) for n in (v[2], v[0], v[1])]


def product(a, b):
    x, y, z, w = a
    i, j, k, r = b
    return (w*i+x*r+y*k-z*j, w*j-x*k+y*r+z*i, w*k+x*j-y*i+z*r, w*r-x*i-y*j-z*k)


def inverse(q):
    return (-q[0], -q[1], -q[2], q[3])


def rotate(q, vector):
    return product(product(q, (*vector, 0)), inverse(q))[:3]


def sample(bone, prop, frame):
    track = bone["tracks"].get(prop) if frame is not None else None
    if track is None:
        return bone[prop]
    keys, values = track["frames"], track["values"]
    i = bisect.bisect_right(keys, frame) - 1
    a = values[i]
    if frame == keys[i] or track["interpolation"] == "STEP":
        return a
    b = values[i+1]
    t = (frame - keys[i]) / (keys[i+1] - keys[i])
    if prop == "rotation":
        dot = sum(x*y for x, y in zip(a, b))
        if dot < 0:
            b = [-v for v in b]
            dot = -dot
        if dot < 0.9995:
            angle = math.acos(dot)
            return [(math.sin((1-t)*angle)*x + math.sin(t*angle)*y)/math.sin(angle) for x, y in zip(a,b)]
    result = [(1-t)*x + t*y for x, y in zip(a, b)]
    if prop == "rotation":
        length = math.sqrt(sum(v*v for v in result))
        return [v/length for v in result]
    return result


def bone_transforms(role, frame):
    bones = role["bones"]
    result = {}

    def visit(name):
        if name not in result:
            bone = bones[name]
            parent_pos, parent_rot = visit(bone["parent"]) if bone["parent"] else ((0, 0, 0), (0, 0, 0, 1))
            step = rotate(parent_rot, sample(bone, "translation", frame))
            result[name] = (tuple(a + b for a, b in zip(parent_pos, step)),
                            product(parent_rot, sample(bone, "rotation", frame)))
        return result[name]

    for name in bones:
        visit(name)
    return result


def elbow_angle(pose, chain):
    shoulder, elbow, hand = (pose[n][0] for n in chain)
    upper, forearm = math.dist(shoulder, elbow), math.dist(elbow, hand)
    if min(upper, forearm) < 1e-6:
        raise ValueError("Degenerate arm in the supplied animation")
    cosine = (upper*upper + forearm*forearm - math.dist(shoulder, hand)**2) / (2*upper*forearm)
    return round(math.degrees(math.acos(max(-1, min(1, cosine)))), 4)


def bake_role(role, last_frame):
    reference = bone_transforms(role, None)
    ordered = list(reference)
    rotations, hips, hands, heads = [], [], [], []
    arms = {}
    if "seal_socket_r" in reference:
        for side, field in (("r", "rightElbowAngles"), ("l", "leftElbowAngles")):
            chain = tuple(f"{joint}_{side}" for joint in ("upperarm", "lowerarm", "hand"))
            if all(joint in reference for joint in chain):
                arms[field] = (chain, [])
    for frame in range(last_frame + 1):
        current = bone_transforms(role, frame)
        rotations.append([[round(v, 7) for v in product(current[n][1], inverse(reference[n][1]))] for n in ordered])
        hips.append([round(v-r, 5) for v,r in zip(current["pelvis"][0], reference["pelvis"][0])])
        if "head" in current:
            heads.append([round(v-r, 5) for v,r in zip(current["head"][0], reference["head"][0])])
        for chain, angles in arms.values():
            angles.append(elbow_angle(current, chain))
        if "seal_socket_r" in current:
            # Offset of the seal socket from the hand in character space at
            # this frame. The native hand may use a different bone basis.
            pos, rot = current["seal_socket_r"]
            hands.append([[round(v-h, 5) for v,h in zip(pos, current["hand_r"][0])],
                          [round(v, 7) for v in rot]])
    role_track = {"names": ordered, "rotations": rotations, "pelvisOffsets": hips, "handSocket": hands, "headOffsets": heads}
    for field, (_, angles) in arms.items():
        role_track[field] = angles
    return role_track


def seal_from_head(tracks):
    def scene_point(role_name, bone_name, offset):
        role = tracks["roles"][role_name]
        p, q = bone_transforms(role, tracks["contactFrame"])[bone_name]
        local = tuple(a + b for a, b in zip(p, rotate(q, offset)))
        return tuple(a + b for a, b in zip(role["translation"], rotate(role["rotation"], local)))

    seal = scene_point("soul", "seal_socket_r", tracks["seal"]["translation"])
    head = scene_point("target", "head", (0, 0, 0))
    return [round(a - b, 5) for a, b in zip(seal, head)]


def mesh_data(glb):
    mesh, = glb.doc["meshes"]
    primitive, = mesh["primitives"]
    if mesh["name"] != "SM_SealBrick" or primitive.get("mode", 4) != 4:
        raise ValueError("Expected the seal brick triangle mesh")
    attr = primitive["attributes"]
    vertices = list(map(position, glb.values(attr["POSITION"])))
    indices = [i for (i,) in glb.values(primitive["indices"])]
    if len(indices) != 7200 or not indices or min(indices) < 0 or max(indices) >= len(vertices):
        raise ValueError("Seal topology differs from the supplied 2,400 triangles")
    # The coordinate reflection already changes glTF counterclockwise
    # triangles to Unreal clockwise front faces.
    return {"vertices": vertices, "indices": indices, "winding": "ue-clockwise",
            "normals": [direction(n) for n in glb.values(attr["NORMAL"])],
            "uv": glb.values(attr["TEXCOORD_0"]),
            "tangents": [[*direction(t), -t[3]] for t in glb.values(attr["TANGENT"])]}


def paired_tracks(glb):
    doc = glb.doc
    nodes = doc["nodes"]
    animation, = [a for a in doc["animations"] if a["name"] == "ShaQiYin_Stagger"]
    parents = {child: i for i, node in enumerate(nodes) for child in node.get("children", [])}
    seal, = [i for i, node in enumerate(nodes) if node["name"] == "ShaQiYin_RightHand"]
    socket = nodes[parents[seal]]["name"]
    if socket != "seal_socket_r" or doc["meshes"][nodes[seal]["mesh"]]["name"] != "SM_SealBrick":
        raise ValueError("Paired preview lost the right-hand seal attachment")
    prop = nodes[seal]
    result = {"fps": 30, "lastFrame": 96, "contactFrame": 52, "roles": {},
              "seal": {"parent": socket, "translation": position(prop.get("translation", [0, 0, 0])),
                       "rotation": rotation(prop.get("rotation", [0, 0, 0, 1])),
                       "scale": scale(prop.get("scale", [1, 1, 1]))}}
    converters = {"translation": position, "rotation": rotation, "scale": scale}
    for skin in doc["skins"]:
        role = {"SK_Soul": "soul", "SK_Monster": "target"}[skin["name"]]
        joints = set(skin["joints"])
        role_node, = [n for n in nodes if n.get("name") == skin["name"]]
        bones = {}
        for i in skin["joints"]:
            node = nodes[i]
            parent = parents.get(i)
            bones[node["name"]] = {
                "parent": nodes[parent]["name"] if parent in joints else None,
                "translation": position(node.get("translation", [0, 0, 0])),
                "rotation": rotation(node.get("rotation", [0, 0, 0, 1])),
                "scale": scale(node.get("scale", [1, 1, 1])), "tracks": {}}
        for channel in animation["channels"]:
            target = channel["target"]
            if target["node"] not in joints:
                continue
            prop = target["path"]
            sampler = animation["samplers"][channel["sampler"]]
            frames = [round(t * 30) for (t,) in glb.values(sampler["input"])]
            values = list(map(converters[prop], glb.values(sampler["output"])))
            interpolation = sampler.get("interpolation", "LINEAR")
            if interpolation not in {"LINEAR", "STEP"} or len(frames) != len(values) or frames != sorted(set(frames)):
                raise ValueError("Unsupported animation sampler")
            if frames[0] != 0 or frames[-1] != result["lastFrame"]:
                raise ValueError("Paired track does not span the full 3.2 seconds")
            bones[nodes[target["node"]]["name"]]["tracks"][prop] = {
                "frames": frames, "values": values, "interpolation": interpolation}
        result["roles"][role] = {"bones": bones, "translation": position(role_node.get("translation", [0, 0, 0])),
                                  "rotation": rotation(role_node.get("rotation", [0, 0, 0, 1]))}
    if set(result["roles"]) != {"soul", "target"} or "seal_socket_r" not in result["roles"]["soul"]["bones"]:
        raise ValueError("Missing performer or seal socket")
    return result


def prepare(action_zip, material_zip, model_glb, output):
    mesh = mesh_data(Glb(model_glb.read_bytes()))
    with zipfile.ZipFile(action_zip) as actions, zipfile.ZipFile(material_zip) as materials:
        for filename in ("AS_Soul_SwiftSeal.fbx", "AS_Monster_StaggerFall.fbx"):
            if not actions.read(filename).startswith(b"Kaydara FBX Binary"):
                raise ValueError(f"Missing FBX source for {filename}")
        if not materials.read("SM_SealBrick.fbx").startswith(b"Kaydara FBX Binary"):
            raise ValueError("Missing FBX source for seal brick")
        tracks = paired_tracks(Glb(actions.read("ShaQiYin_Stagger.glb")))
        textures = {name: materials.read("Textures/" + name) for name in
                    ("T_SealBrick_BaseColor.jpg", "T_SealBrick_NormalDX.jpg", "T_SealBrick_ORM.png")}
    output.mkdir(parents=True, exist_ok=True)
    for name, data in textures.items():
        (output / name).write_bytes(data)
    playback = {k:v for k,v in tracks.items() if k != "roles"}
    playback["sealFromHead"] = seal_from_head(tracks)
    playback["roles"] = {key: {**bake_role(role, tracks["lastFrame"]),
                               "translation": role["translation"], "rotation": role["rotation"]}
                         for key,role in tracks["roles"].items()}
    for name, data in (("seal_mesh.json", mesh), ("execution_tracks.json", tracks), ("execution_pose.json", playback)):
        (output / name).write_text(json.dumps(data, separators=(",", ":"), allow_nan=False), encoding="utf-8")
    return mesh, tracks


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for arg in ("action_zip", "material_zip", "model_glb", "output"):
        parser.add_argument(arg, type=Path)
    args = parser.parse_args()
    mesh, tracks = prepare(args.action_zip, args.material_zip, args.model_glb, args.output)
    print(f"{len(mesh['vertices'])} vertices, {len(mesh['indices'])//3} triangles, "
          f"{tracks['lastFrame']+1} frames, contact at frame {tracks['contactFrame']}")
