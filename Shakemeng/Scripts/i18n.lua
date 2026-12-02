local cached=package.loaded["Shakemeng.i18n"]
if cached then return cached end
local dir=assert(debug.getinfo(1,"S").source:match("^@(.+[\\/])"))
local labels=dofile(dir.."translations.lua")
local moves=dofile(dir.."translated_moves.lua")
local gameKeys=dofile(dir.."localized_game_keys.lua")
local I18n={}
local language,queryAt,names="zh",0,{}

function I18n.language()
    local now=os.clock()
    if now>=queryAt then
        queryAt=now+.25
        local ok,value=pcall(function()
            local library=StaticFindObject("/Script/Engine.Default__KismetInternationalizationLibrary")
            local name=library:GetCurrentLanguage()
            return type(name)=="string" and name or name:ToString()
        end)
        if ok and value~="" then
            local prefix=value:lower():match("^%a+")
            local nextLanguage=prefix=="ja" and "ja" or prefix=="zh" and "zh" or "en"
            if language~=nextLanguage then language,names=nextLanguage,{} end
        end
    end
    return language
end

local function lookup(key,lang)
    if lang=="zh" or type(key)~="string" then return key end
    local row=labels[key] or moves[key]
    if row then return row[lang=="en" and 1 or 2] end
    if names[key] then return names[key] end
    local native=gameKeys[key]
    if native then
        local ok,value=pcall(function()
            local library=StaticFindObject("/Script/ProjectPBZ.Default__PBZBlueprintFunctionLibrary")
            local text=library:MakeTextByKey(native)
            return type(text)=="string" and text or text:ToString()
        end)
        if ok and value~="" and value~=native then names[key]=value;return value end
    end
    if key:find(" / ",1,true) then
        local parts={}
        for part in (key.." / "):gmatch("(.-) / ") do parts[#parts+1]=lookup(part,lang) end
        return table.concat(parts," / ")
    end
    return key
end

-- The native Japanese rich text carries furigana. Our UMG TextBlocks show plain text.
local function plainLabel(value,lang)
    if lang=="ja" and type(value)=="string" and value:find("<r=",1,true) then
        return (value:gsub("<r=[^<>]*>([^<>]*)</>","%1"))
    end
    return value
end

function I18n.text(key,...)
    local lang=I18n.language()
    local message=lookup(key,lang)
    if select("#",...)==0 then return plainLabel(message,lang) end
    local args={...}
    for i,value in ipairs(args) do args[i]=lookup(value,lang) end
    return plainLabel(string.format(message,table.unpack(args)),lang)
end

-- A native health bar provides its name in the current language. Keep the
-- catalogue key only when it identifies the same title (including phase).
function I18n.bossName(native,catalogue)
    if not native or not catalogue or native==catalogue then return native end
    local lang=I18n.language()
    if plainLabel(native,lang)==plainLabel(lookup(catalogue,lang),lang) then return catalogue end
    return native
end

function I18n.list(values,groupRepeated)
    local labels={}
    local lang=I18n.language()
    local previous,count,label
    for _,value in ipairs(values) do
        if groupRepeated and previous==value then
            count=count+1
            labels[#labels]=label.." ×"..count
        else
            previous,count,label=value,1,plainLabel(lookup(value,lang),lang)
            labels[#labels+1]=label
        end
    end
    return table.concat(labels,lang=="en" and ", " or "、")
end

package.loaded["Shakemeng.i18n"]=I18n
return I18n
