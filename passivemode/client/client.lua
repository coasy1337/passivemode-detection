local immortalityDetections = 0

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)

        local playerPed = PlayerPedId()

        -- Immortality Checks
        local isImmortal = GetPedConfigFlag(playerPed, 43, true)
            and GetPedConfigFlag(playerPed, 266, true)
            and GetPedConfigFlag(playerPed, 423, true)

        -- Detection Handler
        if isImmortal then  -- Add Death checks here 
            immortalityDetections = immortalityDetections + 1
        else
            immortalityDetections = 0
        end

        if immortalityDetections >= 4 then
            -- Handle detection (ban, kick, log, etc.)
            immortalityDetections = 0
        end
    end
end)