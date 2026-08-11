function Initialize()
    FindSpotify()
end

function Update()
    FindSpotify()
    return 0
end

function FindSpotify()
    local players = SKIN:ReplaceVariables("[&MeasureStatus:GetPlayerIds()]")

    local spotifyId = nil

    for line in string.gmatch(players, "[^\n]+") do
        local id, name = string.match(line, "(%d+)%s+(.+)")

        if id and name then
            if string.lower(name) == "spotify" then
                spotifyId = id
                break
            end
        end
    end

    -- 9999 funciona como um ID impossível quando o Spotify
    -- não estiver disponível, evitando cair no navegador.
    local newId = spotifyId or "9999"
    local currentId = SKIN:GetVariable("PlayerId")

    if currentId ~= newId then
        SKIN:Bang("!SetVariable", "PlayerId", newId)
        SKIN:Bang("!UpdateMeasureGroup", "Spotify")
        SKIN:Bang("!UpdateMeterGroup", "Audio")
        SKIN:Bang("!Redraw")
    end
end