-- The game thread is the writer. Preserve the v31 tab-separated format and
-- keep the previous complete generation beside the live file on Windows.
local Store = {}

local function contents(path)
    local f, err, code = io.open(path, "rb")
    if not f then return nil, err, code end
    local data, readError = f:read("*a")
    f:close()
    return data, readError
end

local function decode(data)
    local save = { monsters = {} }
    for line in (data .. "\n"):gmatch("([^\n]*)\n") do
        line = line:gsub("\r$", "")
        if line ~= "" then
            local id, name, path = line:match("^([^\t\r]+)\t([^\t\r]*)\t([^\t\r]*)$")
            if not id then return nil, "unrecognized roster format" end
            if id == "active" then
                if save.activeSpeciesId or path ~= "" then return nil, "invalid active row" end
                save.activeSpeciesId = name
            else
                if save.monsters[id] then return nil, "duplicate species" end
                save.monsters[id] = { name = name, assetPath = path }
            end
        end
    end
    if save.activeSpeciesId and not save.monsters[save.activeSpeciesId] then
        return nil, "unknown active species"
    end
    return save
end

local function readCurrent(path)
    local data, err, code = contents(path)
    if data then return data, "primary" end
    if code ~= 2 then return nil, err end
    data, err, code = contents(path .. ".bak")
    if data then return data, "backup" end
    if code ~= 2 then return nil, err end
    return "", "new"
end

function Store.load(path)
    local data, source = readCurrent(path)
    if not data then return nil, source end
    return decode(data)
end

function Store.captureBoss(path, roster, boss)
    local prior, source = readCurrent(path)
    if not prior then return false, source end
    local save, err = decode(prior)
    if not save then return false, err end
    local previousActive = save.activeSpeciesId
    local added, reason = roster.captureBoss(save, boss)
    if not added then return false, reason end

    local entry = save.monsters[boss.speciesId]
    for _, value in ipairs({boss.speciesId, entry.name or "", entry.assetPath or ""}) do
        if type(value) ~= "string" or value:find("[\t\r\n]") then return false, "invalid roster field" end
    end
    -- Keep original entries byte-for-byte, including unknown species from older builds.
    local data = prior
    if #data > 0 and data:sub(-1) ~= "\n" then data = data .. "\n" end
    data = data .. table.concat({boss.speciesId, entry.name or "", entry.assetPath or ""}, "\t") .. "\n"
    if not previousActive then
        data = data .. "active\t" .. save.activeSpeciesId .. "\t\n"
    end
    local valid, invalidReason = decode(data)
    if not valid then return false, invalidReason end

    local tmp, backup = path .. ".tmp", path .. ".bak"
    local f, openError = io.open(tmp, "wb")
    if not f then return false, openError end
    local wrote, writeError = f:write(data)
    local closed, closeError = f:close()
    if not wrote or not closed then return false, writeError or closeError end
    if contents(tmp) ~= data then return false, "temporary roster verification failed" end

    if source == "primary" then
        local removed, removeError, code = os.remove(backup)
        if not removed and code ~= 2 then return false, removeError end
        local moved, moveError = os.rename(path, backup)
        if not moved then return false, moveError end
    end
    local installed, installError = os.rename(tmp, path)
    if not installed then
        if source == "primary" then os.rename(backup, path) end
        return false, installError
    end
    return true, "saved"
end

return Store
