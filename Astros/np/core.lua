local MatrixCore = {}
MatrixCore.__index = MatrixCore

-- Função: MatrixCore.new
-- Lógica: inicializa um objeto de matriz ou vetor a partir de dados brutos. O tipo é
-- inferido pela estrutura da entrada; listas de listas viram matrizes e listas simples
-- viram vetores. Também salva as dimensões para que as operações subsequentes possam
-- verificar compatibilidade e produzir resultados consistentes.
function MatrixCore.new(data, m_type, rows, cols)
    local self = setmetatable({}, MatrixCore)
    self.type = m_type or (type(data[1]) == "table" and "matrix" or "vector")
    self.data = data
    if self.type == "matrix" then
        self.rows = rows or #data
        self.cols = cols or #data[1]
    else
        self.shape = {#data}
    end
    return self
end

-- Função: MatrixCore:__tostring
-- Lógica: converte a estrutura interna em uma string legível para inspeção em
-- console e depuração. Vetores são impressos em linha e matrizes em formato
-- tabular, preservando a organização do conteúdo para facilitar análise visual.
function MatrixCore:__tostring()
    if self.type == "vector" then
        return "[" .. table.concat(self.data, ", ") .. "]"
    elseif self.type == "matrix" then
        local str = "[\n"
        for i = 1, self.rows do
            str = str .. "  [" .. table.concat(self.data[i], ", ") .. "]\n"
        end
        str = str .. "]"
        return str
    end
    return tostring(self.data)
end

-- Função: MatrixCore.__add
-- Lógica: realiza a soma elemento a elemento entre duas matrizes ou dois vetores.
-- A função valida os tipos e a forma dos operandos e, em seguida, percorre cada
-- posição para combinar valores correspondentes, retornando um novo objeto com o
-- resultado da operação.
function MatrixCore.__add(a, b)
    if type(a) == "table" and type(b) == "table" then
        if a.type == "matrix" and b.type == "matrix" then
            local res = {}
            for i = 1, a.rows do
                res[i] = {}
                for j = 1, a.cols do
                    res[i][j] = a.data[i][j] + b.data[i][j]
                end
            end
            return MatrixCore.new(res, "matrix", a.rows, a.cols)
        elseif a.type == "vector" and b.type == "vector" then
            local res = {}
            for i = 1, #a.data do res[i] = a.data[i] + b.data[i] end
            return MatrixCore.new(res, "vector")
        end
    end
    error("Operação de adição inválida para esses tipos.")
end

-- Função: MatrixCore.__mul
-- Lógica: aplica multiplicação por escalar ou realiza a operação de produto por
-- número em uma estrutura. Quando o escalar está à esquerda, a função repete o
-- mesmo cálculo na ordem inversa, preservando a conveniência da sintaxe matemática.
function MatrixCore.__mul(a, b)
    if type(a) == "number" and type(b) == "table" then
        if b.type == "matrix" then
            local res = {}
            for i = 1, b.rows do
                res[i] = {}
                for j = 1, b.cols do res[i][j] = a * b.data[i][j] end
            end
            return MatrixCore.new(res, "matrix", b.rows, b.cols)
        elseif b.type == "vector" then
            local res = {}
            for i = 1, #b.data do res[i] = a * b.data[i] end
            return MatrixCore.new(res, "vector")
        end
    elseif type(a) == "table" and type(b) == "number" then
        return MatrixCore.__mul(b, a)
    end
    error("Para multiplicação matricial use np.dot(A, B)")
end

return MatrixCore
