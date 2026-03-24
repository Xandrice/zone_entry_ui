local Settings = {
    pollIntervalMs = 750, --How long it should wait before checking again for a new zone
    secondsBetweenPopups = 4, --How many seconds between each popup, if it pisses your players off, make it like 7 or 8
    showOnResourceStart = true,
    -- https://docs.fivem.net/docs/game-references/zones/ Find the zone and add it here to disable it. 
    disabledZoneCodes = {
        ALTA = true,   -- Alta
        BURTON = true, -- Burton
        DELPE = true,  -- Del Perro
        HAWICK = true, -- Hawick
        MORN = true,   -- Morningwood
        PBOX = true,   -- Pillbox Hill
        ROCKF = true,  -- Rockford Hills
        RICHM = true,  -- Richman
        TEXTI = true,  -- Textile City
    },
}

local currentZoneCode = nil
local lastPopupTime = 0

local function getZoneDataFromCoords(coords)
    local zoneCode = GetNameOfZone(coords.x, coords.y, coords.z)
    local zoneName = GetLabelText(zoneCode)

    if not zoneName or zoneName == '' or zoneName == 'NULL' then
        zoneName = 'Unknown Area'
    end

    return zoneCode, zoneName
end

local function showZonePopup(zoneName)
    SendNUIMessage({
        action = 'showZone',
        zone = zoneName,
    })
end

CreateThread(function()
    Wait(1000)

    while true do
        local ped = PlayerPedId()

        if ped and ped ~= 0 then
            local coords = GetEntityCoords(ped)
            local zoneCode, zoneName = getZoneDataFromCoords(coords)

            if currentZoneCode ~= zoneCode then
                local now = GetGameTimer()
                local canShow = Settings.showOnResourceStart or currentZoneCode ~= nil
                local outsideCooldown = (now - lastPopupTime) >= (Settings.secondsBetweenPopups * 1000)
                local isDisabled = Settings.disabledZoneCodes[zoneCode] == true

                currentZoneCode = zoneCode

                if not isDisabled and canShow and outsideCooldown then
                    showZonePopup(zoneName)
                    lastPopupTime = now
                end
            end
        end

        Wait(Settings.pollIntervalMs)
    end
end)
