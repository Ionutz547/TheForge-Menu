local IonutUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ionutz547/TheForge-Menu/refs/heads/main/loader-ui.lua"))()

local skipLoader = false
local ffaPlaceIds = { }

if table.find(ffaPlaceIds, game.PlaceId) then
    skipLoader = true
    warn("[Ionut]: FFA mode detected - Loader skipped.")
end

local supported = {
    ['Wave'] = true,
    ['Zenith'] = true,
    ['Volcano'] = true,
    ['Hydrogen'] = true,
    ['Macsploit'] = true,
    ['Seliware'] = true,
    ['Potassium'] = true,
    ['Volt'] = true,
    ['ChocoSploit'] = true,
    ['Bunni'] = true,
    ['Delta'] = true,
    ['Velocity'] = true,
}

local ids = {
    {
        display = 'Rivals',
        uuid = 'VyFVJi45cKvFwuqvm5MuWacP8gCc8jmG', 
        find = {
            universe = 6035872082,
        }
    },
    {
        display = 'The Forge',
        noKeySystem = true,
        uuid = 'gsEls4BxF85jo5NM6YFOLs3Nqobn0frt',
        find = {
            universe = 7671049560,
            place = { 76558904092080, 129009554587176, 131884594917121, 74414241680540, 84980181568016 }
        },
    },
    {
        display = 'Fish It!',
        uuid = 'Q4IqqVjdBysdkVkdJ5FtO2E7iUERd0es',
        find = {
            universe = 6701277882,
            place = 121864768012064
        }
    },
    {
        display = 'Fisch',
        uuid = 'gTTBf1d0ipaD0BdF5cbQ3o65Gpa1yN2C',
        noKeySystem = true,
        find = {
            name = 'fisch',
            universe = 5750914919
        }
    },
    {
        display = 'Bladeball',
        uuid = 'u7vuejIJwYV4GVCV2COrRDTPrEInNJLq',
        noKeySystem = true,
        find = {
            universe = 4777817887
        }
    },
    {
        display = '99 Nights into Diddy',
        uuid = 'TddkRektiTts3K4ms4RIg50Xw4UBJrMJ',
        find = {
            universe = 7326934954
        }
    },
    {
        display = 'Abyss',
        uuid = 'l7dmEBvxuHbCGqVs8t6yWyvOiyJiexTH',
        find = {
            universe = 8144728961
        }
    },
    {
        display = 'Be a Lucky Block',
        uuid = 'SqDLQVnjlvExxDnLPtsYKpx0glvI5coN',
        find = {
            universe = 9787206684
        }
    },
    {
        display = 'BeABrainrot',
        uuid = 'Jw7k6iE4aDmWru3IdU4WsvAkBlSjX1EU',
        find = {
            universe = 9875383684
        }
    },
    {
        display = 'EmergencyHamburg',
        uuid = 'v4konb0w8vbNn6TXTPEQEXswuVCy0Nnx',
        find = {
            universe = 2992873140,
            place = 7711635737
        }
    },
    {
        display = 'SailorPiece',
        uuid = 'uhCw7bx5H8nMqvBTvXLegTPqCyGQPQka',
        find = {
            universe = 9186719164
        }
    },
    {
        display = 'SoloHunters',
        uuid = 'QgL3ICgtLFlWnUOuER4eQ2wSKciDEEFe',
        find = {
            universe = 7394964165
        }
    },
    {
        display = 'Ultimate Gym Game',
        uuid = 'hjlEkKURRWolDd3r8QskeETIvhSJmkB4',
        find = {
            universe = 10271723279,
            place = 87229519582692
        }
    }
}

local name, version = identifyexecutor and identifyexecutor()
name, version = name or '?', version or '?'
local isSupported = not not supported[name]

if not isSupported then
    warn(string.format('⚠ This executor (%s) should be working, but if you experience issues, please contact support for help.', name))
end

local place, universe = game.PlaceId or 0, game.GameId or 0
local service = game:GetService('MarketplaceService')
local isMarket, market = pcall(service.GetProductInfo, service, place)

local parsed, currentScript = { }, nil

local function parse(this)
    if type(this) == 'number' then
        return { this }
    end
    return this
end

for _, scriptData in ipairs(ids) do
    parsed[_] = {
        uuid = scriptData.uuid,
        noKeySystem = scriptData.noKeySystem,
        ffaLoaderUrl = 'https://api.luaauth.com/loader/' .. scriptData.uuid,
        find = {
            universe = parse(scriptData.find.universe) or { },
            place = parse(scriptData.find.place) or { },
            name = scriptData.find.name,
            fn = scriptData.find.fn
        }
    }
    parsed[_].display = scriptData.display or scriptData.find.name or scriptData.uuid or '?'
end

for _, data in pairs(parsed) do
    if type(data.find.fn) == 'function' then
        local success, status = pcall(data.find.fn, data)
        if success and status then
            currentScript = data
            break
        end
    end

    if table.find(data.find.universe, universe) then
        currentScript = data
        break
    end

    if table.find(data.find.place, place) then
        currentScript = data
        break
    end

    if isMarket and market and data.find.name then
        local marketName = market.Name:lower()
        local searchName = data.find.name:lower()
        if marketName:find(searchName) then
            currentScript = data
            break
        end
    end
end

if IonutUI and IonutUI.init then
    if skipLoader and currentScript then
        currentScript.noKeySystem = true
    end
    IonutUI.init(currentScript)
elseif currentScript and (skipLoader or currentScript.noKeySystem) then
    warn(string.format("[Ionut]: Loader skipped for %s (FFA mode detected)", currentScript.display))
    local success, err = pcall(function()
        local baseURL = 'https://api.luaauth.com/loader'
        local url = string.format('%s/%s', baseURL, currentScript.uuid)
        loadstring(game:HttpGet(url))()
    end)
    if not success then
        warn("[Ionut]: Failed to load script directly:", err)
    end
else
    warn("[Ionut]: Failed to load UI module.")
end
