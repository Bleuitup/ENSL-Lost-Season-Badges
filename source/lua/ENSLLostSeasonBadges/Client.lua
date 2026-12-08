-- Main-menu ownership. Outside a server nothing grants these awards, so the
-- badge customizer would not list them. Mark the local account's earned awards
-- as owned on this client only; servers running the mod still validate every
-- selection against their own grants (Server.lua).
Script.Load("lua/ENSLLostSeasonBadges/Recipients_Server.lua")

local function AddLocalAwards(badges)
    local steamId = Client.GetSteamId and Client.GetSteamId() or 0
    local earned = steamId > 0 and ENSL_LostSeasonBadges.Recipients[steamId]
    if earned then
        for _, badgeName in ipairs(earned) do
            badges[#badges + 1] = badgeName
        end
    end
    return badges
end

-- Vanilla calls this when the Hive profile arrives (menu2/GUILocalPlayerProfileData.lua).
local originalFetchBadges = Badges_FetchBadges
function Badges_FetchBadges(clientId, response)
    return originalFetchBadges(clientId, AddLocalAwards(response or {}))
end

-- Also apply once now, so the menu lists them even if the Hive profile never loads.
Badges_FetchBadges(nil, {})
