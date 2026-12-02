-- The standalone GLB and the paired preview share mesh space. The preview's
-- seal_socket_r child transform is applied by the animation player.
local assets, json = ...
local Model = {}
local geometry
local base = "/InterchangeAssets/gltf/MaterialInstances/MI_Default_Opaque.MI_Default_Opaque"
local textures = {
    {file="T_SealBrick_BaseColor.jpg",srgb=true,parameters={"BaseColorTexture"}},
    {file="T_SealBrick_NormalDX.jpg",srgb=false,parameters={"NormalTexture"}},
    {file="T_SealBrick_ORM.png",srgb=false,parameters={"MetallicRoughnessTexture","OcclusionTexture"}},
}
local function valid(o) return o and o:IsValid() end
local identity = {Translation={X=0,Y=0,Z=0},Rotation={X=0,Y=0,Z=0,W=1},Scale3D={X=1,Y=1,Z=1}}

local function loadGeometry()
    if geometry then return geometry end
    local f = assert(io.open(assets.."seal_mesh.json","rb"))
    local data=f:read("*a")
    f:close()
    local mesh=json.decode(data)
    -- v96-v99 exports flipped triangle order a second time. Keep old
    -- local asset folders usable with the opaque, single-sided material.
    if not mesh.winding then
        for i=1,#mesh.indices,3 do
            mesh.indices[i+1],mesh.indices[i+2]=mesh.indices[i+2],mesh.indices[i+1]
        end
    end
    local v,n,uv,t={},{},{},{}
    for i,p in ipairs(mesh.vertices) do
        local normal,coord,tangent=mesh.normals[i],mesh.uv[i],mesh.tangents[i]
        v[i]={X=p[1],Y=p[2],Z=p[3]}
        n[i]={X=normal[1],Y=normal[2],Z=normal[3]}
        uv[i]={X=coord[1],Y=coord[2]}
        t[i]={TangentX={X=tangent[1],Y=tangent[2],Z=tangent[3]},bFlipTangentY=tangent[4]<0}
    end
    geometry={v,mesh.indices,n,uv,{},t}
    return geometry
end

function Model.attach(owner)
    local data=loadGeometry()
    local cls=StaticFindObject("/Script/ProceduralMeshComponent.ProceduralMeshComponent")
    local mesh=owner:AddComponentByClass(cls,true,identity,false)
    assert(valid(mesh),"Cannot create the seal mesh")
    mesh:SetHiddenInGame(true,false)
    mesh:SetCollisionEnabled(0)
    mesh:CreateMeshSection(0,data[1],data[2],data[3],data[4],data[5],data[6],false)
    assert(mesh:GetNumSections()==1,"Seal geometry was not created")
    local parent=LoadAsset(base)
    assert(valid(parent),"glTF opaque material unavailable")
    local material=mesh:CreateDynamicMaterialInstance(0,parent,FName("ShaQiYin"))
    assert(valid(material),"Cannot create seal material")
    local rendering=StaticFindObject("/Script/Engine.Default__KismetRenderingLibrary")
    for _,entry in ipairs(textures) do
        if not valid(entry.texture) then
            local tex=rendering:ImportFileAsTexture2D(owner,assets..entry.file)
            assert(valid(tex) and tex:Blueprint_GetSizeX()==1024,"Cannot import "..entry.file)
            tex.SRGB=entry.srgb
            entry.texture=tex
        end
        for _,parameter in ipairs(entry.parameters) do
            material:SetTextureParameterValue(FName(parameter),entry.texture)
        end
    end
    material:SetScalarParameterValue(FName("SpecularFactor"),0.66)
    for _,entry in ipairs(textures) do
        for _,parameter in ipairs(entry.parameters) do
            local assigned=material:K2_GetTextureParameterValue(FName(parameter))
            assert(valid(assigned) and assigned:GetAddress()==entry.texture:GetAddress(),"Seal texture missing: "..parameter)
        end
    end
    return mesh
end
return Model
