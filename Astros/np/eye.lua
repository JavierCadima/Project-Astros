-- Função: criar_matriz_identidade
-- Lógica: gera uma matriz quadrada com todos os elementos zero e com 1 na diagonal
-- principal. A estrutura é montada por dupla iteração sobre linhas e colunas,
-- usando a comparação i == j como critério para posicionar o valor unitário.
local MatrixCore = require("Astros.np.core")

return function(n)
    local mat = {}
    for i = 1, n do
        mat[i] = {}
        for j = 1, n do
            mat[i][j] = (i == j) and 1 or 0
        end
    end
    return MatrixCore.new(mat, "matrix", n, n)
end
