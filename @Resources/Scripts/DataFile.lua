-- ============================================================
-- THALESHUD // DATA FILE
-- DataFile.lua
--
-- Os arquivos de dados pessoais (Data\Mission.inc e
-- Data\Goals.inc) não ficam no Git. Na primeira carga do
-- skin, eles são criados a partir do modelo *.example.inc.
-- ============================================================

local DataFile = {}


local function FileExists(path)

    local file = io.open(path, 'r')

    if file then
        file:close()
        return true
    end

    return false

end


local function CopyFile(source, target)

    local input = io.open(source, 'rb')

    if not input then
        return false
    end

    local content = input:read('*a')
    input:close()

    local output = io.open(target, 'wb')

    if not output then
        return false
    end

    output:write(content)
    output:close()

    return true

end


-- Retorna o caminho de Data\<name>.inc.
function DataFile.Path(name)

    return
        SKIN:GetVariable('@') ..
        'Data\\' .. name .. '.inc'

end


-- Cria Data\<name>.inc a partir de Data\<name>.example.inc
-- quando ele ainda não existe. Atualiza o skin para que o
-- @Include leia o arquivo recém-criado.
function DataFile.Ensure(name)

    local target = DataFile.Path(name)

    if FileExists(target) then
        return
    end

    local source =
        SKIN:GetVariable('@') ..
        'Data\\' .. name .. '.example.inc'

    if CopyFile(source, target) then
        SKIN:Bang('!Refresh')
    end

end


return DataFile
