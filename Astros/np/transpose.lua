-- Função: transpor_matriz
-- Lógica: troca linhas por colunas de uma matriz. O algoritmo percorre os índices da
-- matriz original e escreve cada elemento em uma nova posição invertida, criando uma
-- estrutura com número de linhas igual ao número original de colunas e vice-versa.
local MatrixCore = require("Astros.np.core")

return function(A)
    assert(A.type == "matrix", "A transposição é suportada apenas para matrizes.")
    local trans = {}
    for j = 1, A.cols do
        trans[j] = {}
        for i = 1, A.rows do
            trans[j][i] = A.data[i][j]
        end
    end
    return MatrixCore.new(trans, "matrix", A.cols, A.rows)
end
