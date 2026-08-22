-- Função: produto_ponto
-- Lógica: calcula a multiplicação entre duas matrizes ou o produto escalar entre
-- dois vetores. Para matrizes, itera sobre linhas e colunas acumulando a soma dos
-- produtos correspondentes; para vetores, soma os produtos elemento a elemento,
-- validando as dimensões antes de executar a operação.
local MatrixCore = require("Astros.np.core")

return function(A, B)
    if A.type == "matrix" and B.type == "matrix" then
        assert(A.cols == B.rows, "Dimensões incompatíveis para multiplicação de matrizes.")
        local C = {}
        for i = 1, A.rows do
            C[i] = {}
            for j = 1, B.cols do
                local sum = 0
                for k = 1, A.cols do
                    sum = sum + A.data[i][k] * B.data[k][j]
                end
                C[i][j] = sum
            end
        end
        return MatrixCore.new(C, "matrix", A.rows, B.cols)
    elseif A.type == "vector" and B.type == "vector" then
        assert(#A.data == #B.data, "Vetores devem ter o mesmo tamanho.")
        local sum = 0
        for i = 1, #A.data do
            sum = sum + A.data[i] * B.data[i]
        end
        return sum
    else
        error("Combinação de tipos não suportada para dot product.")
    end
end
