--- The main module of f3x-wrapper
-- @module f3x-wrapper
-- @remake by FAYU-HUB
-- @author bqmb3
-- @license MIT
-- @copyright bqmb3 2024

local F3X = {}

local plr = game:GetService("Players").LocalPlayer

function F3X.new(init)
    if init then _G.F3X__init_func = init end
    return F3X
end

function EnsureInitialized(self)
    if self._endpoint and self._endpoint:FindFirstAncestorOfClass("DataModel") then return end
    local init = _G.F3X__init_func or function()
        game.Players:Chat(':f3x')
        return plr.Backpack:WaitForChild('Building Tools', 1)
    end
    local Tool = init() or plr.Backpack:WaitForChild('Building Tools', 1)
    assert(Tool, "Cannot find F3X tool")

    local Core = Tool:WaitForChild('Core', 1)
    assert(Core, "Cannot find F3X core")

    local SyncAPI = Tool:WaitForChild('SyncAPI', 1)
    assert(SyncAPI, "Cannot find F3X Sync API")

    local ServerEndpoint = SyncAPI:WaitForChild('ServerEndpoint', 1)
    assert(ServerEndpoint, "Cannot find F3X server endpoint")
    self._core = Core
    self._endpoint = ServerEndpoint
end

_G.F3X__EnsureInitialized = EnsureInitialized

function F3X:RecolorHandle(NewColor)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("RecolorHandle", NewColor)
end

function F3X:CloneParts(Items, Parent)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("Clone", Items, Parent)
end

function F3X:Clone(Item, Parent)
    return self:CloneParts({Item}, Parent or Item.Parent)[1]
end

function F3X:CreatePart(PartType, Position, Parent)
    EnsureInitialized(self)
    if PartType == 'VehicleSeat' then
        PartType = 'Vehicle Seat'
    end
    return self._endpoint:InvokeServer("CreatePart", PartType, Position, Parent or workspace)
end

function F3X:CreateGroup(Type, Parent, Items)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateGroup", Type, Parent or workspace, Items)
end

function F3X:Ungroup(Groups)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("Ungroup", Groups)
end

function F3X:SetParent(Items, Parent)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SetParent", Items, Parent)
end

function F3X:SetNames(Items, Name)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SetName", Items, Name)
end

function F3X:SetName(Item, Name)
    return self:SetNames({Item}, Name)
end

function F3X:RemoveParts(Objects)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("Remove", Objects)
end

function F3X:Remove(Object)
    return self:RemoveParts({Object})
end

function F3X:UndoRemovedParts(Objects)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("UndoRemove", Objects)
end

function F3X:UndoRemove(Object)
    return self:UndoRemovedParts({Object})
end

function F3X:MoveParts(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncMove", Changes)
end

function F3X:Move(Part, CFrame)
    return self:MoveParts({{["Part"] = Part, ["CFrame"] = CFrame}})
end

function F3X:MoveTo(Part, Position)
    return self:MoveParts({{["Part"] = Part, ["CFrame"] = CFrame.new(Position)}})
end

function F3X:ResizeParts(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncResize", Changes)
end

function F3X:Resize(Part, Size, cf)
    return self:ResizeParts({{["Part"] = Part, ["Size"] = Size, ["CFrame"] = cf or Part.CFrame}})
end

function F3X:RotateParts(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("Rotate", Changes)
end

function F3X:Rotate(Part, CFrame)
    return self:RotateParts({{["Part"] = Part, ["CFrame"] = CFrame}})
end

function F3X:SetColors(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncColor", Changes)
end

function F3X:SetColor(Part, Color)
    return self:SetColors({{["Part"] = Part, ["Color"] = Color}})
end

function F3X:SetPartsSurfaces(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncSurface", Changes)
end

function F3X:SetSurfaces(Part, Surfaces)
    return self:SetPartsSurfaces({{["Part"] = Part, ["Surfaces"] = Surfaces}})
end

function F3X:SetSurface(Part, Face, SurfaceType)
    return self:SetSurfaces(Part, {[Face] = SurfaceType})
end

function F3X:CreateLights(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateLight", Changes)
end

function F3X:CreateLight(Part, LightType)
    return self:CreateLights({{["Part"] = Part, ["LightType"] = LightType}})[1]
end

function F3X:SetLights(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncLighting", Changes)
end

function F3X:CreateDecorations(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateDecoration", Changes)
end

function F3X:SetDecorations(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncDecorate", Changes)
end

function F3X:CreateMeshes(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateMeshes", Changes)
end

function F3X:CreateMeshesOnParts(Objects)
    EnsureInitialized(self)
    local Changes = {}
    for _, v in ipairs(Objects) do
        table.insert(Changes, {["Part"] = v})
    end
    return self._endpoint:InvokeServer("CreateMeshes", Changes)
end

function F3X:SetMeshes(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncMesh", Changes)
end

function F3X:SetMesh(Part, MeshId, TextureId, Scale, Offset)
    return self:SetMeshes({{
        ["Part"] = Part, 
        ["MeshId"] = MeshId, 
        ["TextureId"] = TextureId, 
        ["Scale"] = Scale or Vector3.new(1, 1, 1), 
        ["Offset"] = Offset or Vector3.new(0, 0, 0)
    }})
end

function F3X:CreateTextures(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateTextures", Changes)
end

function F3X:SetTextures(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncTexture", Changes)
end

function F3X:SetAnchors(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncAnchor", Changes)
end

function F3X:Anchor(Part)
    return self:SetAnchors({{["Part"] = Part, ["Anchored"] = true}})
end

function F3X:Unanchor(Part)
    return self:SetAnchors({{["Part"] = Part, ["Anchored"] = false}})
end

function F3X:SetCollisions(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncCollision", Changes)
end

function F3X:SetCollision(Part, CanCollide)
    return self:SetCollisions({{["Part"] = Part, ["CanCollide"] = CanCollide}})
end

function F3X:SetMaterials(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncMaterial", Changes)
end

function F3X:SetMaterial(Part, Material)
    return self:SetMaterials({{["Part"] = Part, ["Material"] = Material}})
end

function F3X:SetTransparency(Part, Transparency)
    return self:SetMaterials({{["Part"] = Part, ["Transparency"] = Transparency}})
end

function F3X:SetTransparencies(Changes)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("SyncMaterial", Changes)
end

function F3X:SetReflectance(Part, Reflectance)
    return self:SetMaterials({{["Part"] = Part, ["Reflectance"] = Reflectance}})
end

function F3X:CreateWelds(Parts, TargetPart)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("CreateWelds", Parts, TargetPart)
end

function F3X:RemoveWelds(Welds)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("RemoveWelds", Welds)
end

function F3X:UndoRemovedWelds(Welds)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("UndoRemoveWeld", Welds)
end

function F3X:Export(Parts)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("Export", Parts)
end

function F3X:IsHttpServiceEnabled()
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("IsHttpServiceEnabled")
end

function F3X:ExtractMeshFromAsset(AssetId)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("ExtractMeshFromAsset", AssetId)
end

function F3X:ExtractImageFromDecal(DecalAssetId)
    EnsureInitialized(self)
    return self._endpoint:InvokeServer("ExtractImageFromDecal", DecalAssetId)
end

function F3X:SetMouseLockEnabled(Enabled)
    EnsureInitialized(self)
    return self.endpoint:InvokeServer("SetMouseLockEnabled", Enabled)
end

function F3X:SetLocked(Items, Locked)
    EnsureInitialized(self)
    return self.endpoint:InvokeServer("SetLocked", Items, Locked)
end

function F3X:GetSelectedParts()
    EnsureInitialized(self)
    return require(self._core).Selection.Parts
end

return F3X
