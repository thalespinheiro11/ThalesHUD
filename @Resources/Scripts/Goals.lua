-- ============================================================
-- THALESHUD // GOALS
-- Goals.lua
-- ============================================================


-- ============================================================
-- COMPLETE PERSONAL GOAL
-- ============================================================

function CompletePersonal(index)

    index = tonumber(index)

    if not index then
        return
    end

    local dataFile =
        SKIN:GetVariable('@') ..
        'Data\\Goals.inc'

    local goals = {}

    for i = 1, 4 do

        local goal =
            SKIN:GetVariable(
                'Personal' .. i
            )

        if goal and goal ~= '' then
            table.insert(goals, goal)
        end

    end

    if index < 1 or index > #goals then
        return
    end

    table.remove(goals, index)

    for i = 1, 4 do

        local value =
            goals[i] or ''

        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            'Personal' .. i,
            value,
            dataFile
        )

    end

    SKIN:Bang('!Refresh')

end


-- ============================================================
-- COMPLETE PROJECT GOAL
-- ============================================================

function CompleteProject(index)

    index = tonumber(index)

    if not index then
        return
    end

    local dataFile =
        SKIN:GetVariable('@') ..
        'Data\\Goals.inc'

    local goals = {}

    for i = 1, 4 do

        local goal =
            SKIN:GetVariable(
                'Project' .. i
            )

        if goal and goal ~= '' then
            table.insert(goals, goal)
        end

    end

    if index < 1 or index > #goals then
        return
    end

    table.remove(goals, index)

    for i = 1, 4 do

        local value =
            goals[i] or ''

        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            'Project' .. i,
            value,
            dataFile
        )

    end

    SKIN:Bang('!Refresh')

end