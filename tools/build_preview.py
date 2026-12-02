"""Build an installable preview using the supplied art or the assets from a release."""

import argparse
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from prepare_execution_assets import prepare


ROOT = Path(__file__).resolve().parents[1]
VERSION_PATTERN = r"v0\.[0-9]{3}(?:-rc[1-9][0-9]*)?"
ASSETS = (
    "execution_pose.json", "execution_tracks.json", "seal_mesh.json",
    "T_SealBrick_BaseColor.jpg", "T_SealBrick_NormalDX.jpg", "T_SealBrick_ORM.png",
)


def verify_install_versions(name, text, version):
    patterns = (rf"Duel prototype ({VERSION_PATTERN}) registered",
                rf"Shakemeng-({VERSION_PATTERN})(?:-(?:preview|source))?\.zip",
                rf"当前可安装的本地预览包是 \*\*({VERSION_PATTERN})\*\*")
    for pattern in patterns:
        for found in re.findall(pattern, text):
            if found != version:
                raise ValueError(f"{name} refers to {found}, expected {version}")


def player_archive_name(version, *, release=False):
    if release and "-rc" in version:
        raise ValueError("A release package requires a stable v0.xxx registration")
    suffix = "" if release or "-rc" in version else "-preview"
    return f"Shakemeng-{version}{suffix}.zip"


def build(action_zip, material_zip, model_glb, output_dir, *, assets_dir=None, release=False):
    main = ROOT / "Shakemeng/Scripts/main.lua"
    registration = re.search(rf"Duel prototype ({VERSION_PATTERN}) registered", main.read_text(encoding="utf-8"))
    if registration is None:
        raise ValueError("Missing release version in main.lua")
    version = registration[1]
    for name in ("README.md", "PLAYER-GUIDE.md"):
        verify_install_versions(name, (ROOT / name).read_text(encoding="utf-8"), version)
    tracked = subprocess.check_output(
        ["git", "ls-files", "-z", "--", ":(glob)Shakemeng/Scripts/*.lua"], cwd=ROOT
    ).decode("utf-8").split("\0")
    if "Shakemeng/Scripts/main.lua" not in tracked:
        raise ValueError("Expected the tracked Shakemeng entry point")
    files = {name: ROOT / name for name in tracked if name}
    for name in ("Shakemeng/enabled.txt", "LICENSE", "README.md", "PLAYER-GUIDE.md"):
        files[name] = ROOT / name

    output_dir.mkdir(parents=True, exist_ok=True)
    archive = output_dir / player_archive_name(version, release=release)
    with TemporaryDirectory(dir=output_dir) as folder:
        staging = Path(folder)
        native = staging / "steam_confirm.dll"
        cc = [os.environ.get("ZIG", "zig"), "cc", "-target", "x86_64-windows-gnu"]
        obj = staging / "steam_confirm.o"
        subprocess.run([*cc, "-c", "-Os", "-g0", "-fno-stack-protector",
                        str(ROOT / "Shakemeng/Native/steam_confirm.c"), "-o", str(obj)], check=True)
        subprocess.run([*cc, "-shared", "-s", "-nostdlib", str(obj),
                        "-lkernel32", "-luser32", "-o", str(native)], check=True,
                       env={**os.environ, "SOURCE_DATE_EPOCH": "0"})
        files["Shakemeng/Native/steam_confirm.dll"] = native
        assets = assets_dir
        if assets is None:
            assets = staging / "Assets"
            prepare(action_zip, material_zip, model_glb, assets)
        for name in ASSETS:
            files["Shakemeng/Assets/" + name] = assets / name
        temporary_zip = staging / archive.name
        with ZipFile(temporary_zip, "w") as package:
            for name, path in sorted(files.items()):
                # ZipInfo's fixed timestamp keeps build times out of the artifact.
                info = ZipInfo(name)
                info.create_system = 3
                info.external_attr = 0o100644 << 16
                data = path.read_bytes()
                if name == "LICENSE" or path.suffix in {".lua", ".md", ".txt"}:
                    data = data.replace(b"\r\n", b"\n")
                package.writestr(info, data, compress_type=ZIP_DEFLATED)
        temporary_zip.replace(archive)
    return archive


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for arg in ("action_zip", "material_zip", "model_glb"):
        parser.add_argument(arg, nargs="?", type=Path)
    parser.add_argument("--assets-dir", type=Path, help="Shakemeng/Assets from an extracted release")
    parser.add_argument("--release", action="store_true", help="Use the public v0.xxx player download name")
    parser.add_argument("--output-dir", type=Path, default=ROOT / "dist")
    args = parser.parse_args()
    sources = (args.action_zip, args.material_zip, args.model_glb)
    if (args.assets_dir is None and not all(sources)) or (args.assets_dir is not None and any(sources)):
        parser.error("supply the three source art files or --assets-dir DIRECTORY")
    print(build(*sources, args.output_dir, assets_dir=args.assets_dir, release=args.release))
