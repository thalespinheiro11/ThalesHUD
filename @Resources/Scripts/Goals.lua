-- ============================================================
-- THALESHUD // GOALS
-- Goals.lua
-- ============================================================


local DataFile =
    dofile(SKIN:GetVariable('@') .. 'Scripts\\DataFile.lua')

local MAX_GOALS = 4


function Initialize()

    DataFile.Ensure('Goals')

end


-- ============================================================
-- COMPLETE GOAL
--
-- Remove o item <index> da lista <prefix>1..4 e compacta o
-- restante (ex.: Personal1..Personal4).
-- ============================================================

local function CompleteGoal(prefix, index)

    index = tonumber(index)

    if not index then
        return
    end

    local goals = {}

    for i = 1, MAX_GOALS do

        local goal =
            SKIN:GetVariable(prefix .. i)

        if goal and goal ~= '' then
            table.insert(goals, goal)
        end

    end

    if index < 1 or index > #goals then
        return
    end

    table.remove(goals, index)

    local dataFile = DataFile.Path('Goals')

    for i = 1, MAX_GOALS do

        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            prefix .. i,
            goals[i] or '',
            dataFile
        )

    end

    SKIN:Bang('!Refresh')

end


function CompletePersonal(index)

    CompleteGoal('Personal', index)

end


function CompleteProject(index)

    CompleteGoal('Project', index)

end
