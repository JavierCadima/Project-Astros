-- Função: calcular_inversa
-- Lógica: determina a inversa de uma matriz quadrada por meio do método de
-- Gauss-Jordan. A matriz original é ampliada com a identidade, e operações de linha
-- são aplicadas até que o lado esquerdo se torne a identidade; o lado direito passa
-- a conter a matriz inversa resultante.
local MatrixCore = require("Astros.np.core")

return function(A)
    assert(A.type == "matrix" and A.rows == A.cols, "A matriz deve ser quadrada para ter inversa.")
    local n = A.rows
    local M = {}
    for i = 1, n do
        M[i] = {}
        for j = 1, n do M[i][j] = A.data[i][j] end
        for j = 1, n do M[i][n + j] = (i == j) and 1 or 0 end
    end

    for i = 1, n do
        local pivot = i
        for k = i + 1, n do
            if math.abs(M[k][i]) > math.abs(M[pivot][i]) then pivot = k end
        end
        if math.abs(M[pivot][i]) < 1e-12 then error("Matriz singular, não possui inversa.") end
        M[i], M[pivot] = M[pivot], M[i]

        local pivotVal = M[i][i]
        for j = 1, 2 * n do M[i][j] = M[i][j] / pivotVal end

        for k = 1, n do
            if k ~= i then
                local factor = M[k][i]
                for j = 1, 2 * n do
                    M[k][j] = M[k][j] - factor * M[i][j]
                end
            end
        end
    end

    local invData = {}
    for i = 1, n do
        invData[i] = {}
        for j = 1, n do
            invData[i][j] = M[i][n + j]
        end
    end
    return MatrixCore.new(invData, "matrix", n, n)
end
