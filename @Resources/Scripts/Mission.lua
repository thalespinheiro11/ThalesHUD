-- ============================================================
-- THALESHUD // MISSION
-- Mission.lua
--
-- ACTIVE  = tarefa em execução
-- GOALS   = fila das próximas tarefas
--
-- Clique na ACTIVE:
-- Goal1 -> MissionName
-- Goal2 -> Goal1
-- Goal3 -> Goal2
-- Goal4 -> Goal3
-- Goal5 -> Goal4
-- Goal5 -> vazio
--
-- Clique em uma GOAL:
-- remove apenas aquela tarefa da fila
-- ============================================================


-- ============================================================
-- GET DATA FILE
-- ============================================================

local DataFile =
    dofile(SKIN:GetVariable('@') .. 'Scripts\\DataFile.lua')

local function GetDataFile()

    return DataFile.Path('Mission')

end


function Initialize()

    DataFile.Ensure('Mission')

end


-- ============================================================
-- GET GOALS
-- Retorna somente metas preenchidas.
-- ============================================================

local function GetGoals()

    local goals = {}

    for i = 1, 5 do

        local goal =
            SKIN:GetVariable(
                'Goal' .. i
            )

        if goal and goal ~= '' then
            table.insert(goals, goal)
        end

    end

    return goals

end


-- ============================================================
-- WRITE GOALS
-- Compacta novamente Goal1 -> Goal5.
-- ============================================================

local function WriteGoals(goals)

    local dataFile =
        GetDataFile()

    for i = 1, 5 do

        local value =
            goals[i] or ''

        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            'Goal' .. i,
            value,
            dataFile
        )

    end

end


-- ============================================================
-- COMPLETE ACTIVE
--
-- Conclui a missão atual.
-- A primeira meta da fila vira a nova ACTIVE.
-- ============================================================

function CompleteActive()

    local dataFile =
        GetDataFile()

    local goals =
        GetGoals()

    -- --------------------------------------------------------
    -- Existe uma próxima missão na fila
    -- --------------------------------------------------------

    if #goals > 0 then

        local nextMission =
            goals[1]

        -- Remove Goal1 da fila
        table.remove(goals, 1)

        -- Goal1 vira a nova missão ativa
        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            'MissionName',
            nextMission,
            dataFile
        )

        -- Compacta o restante
        WriteGoals(goals)

    else

        -- ----------------------------------------------------
        -- Não existe próxima missão
        -- ----------------------------------------------------

        SKIN:Bang(
            '!WriteKeyValue',
            'Variables',
            'MissionName',
            'NO ACTIVE MISSION',
            dataFile
        )

        WriteGoals({})

    end

    SKIN:Bang('!Refresh')

end


-- ============================================================
-- COMPLETE GOAL
--
-- Remove uma tarefa específica da fila.
-- ============================================================

function CompleteGoal(index)

    index =
        tonumber(index)

    if not index then
        return
    end

    local goals =
        GetGoals()

    if index < 1 or index > #goals then
        return
    end

    table.remove(
        goals,
        index
    )

    WriteGoals(goals)

    SKIN:Bang('!Refresh')

end