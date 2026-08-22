-- Função: calcular_determinante
-- Lógica: calcula o determinante de uma matriz quadrada usando eliminação Gaussiana
-- com pivotamento parcial. A ideia é transformar a matriz em uma forma triangular
-- superior, onde o determinante pode ser obtido como o produto dos elementos da
-- diagonal principal, ajustando o sinal quando ocorre troca de linhas.
return function(A)
    assert(A.type == "matrix" and A.rows == A.cols, "A matriz deve ser quadrada.")
    local n = A.rows
    local M = {}
    for i = 1, n do
        M[i] = {}
        for j = 1, n do M[i][j] = A.data[i][j] end
    end

    local det = 1
    for i = 1, n do
        local pivot = i
        for k = i + 1, n do
            if math.abs(M[k][i]) > math.abs(M[pivot][i]) then
                pivot = k
            end
        end
        if pivot ~= i then
            M[i], M[pivot] = M[pivot], M[i]
            det = -det
        end
        if M[i][i] == 0 then return 0 end
        det = det * M[i][i]
        for k = i + 1, n do
            local factor = M[k][i] / M[i][i]
            for j = i + 1, n do
                M[k][j] = M[k][j] - factor * M[i][j]
            end
        end
    end
    return det
end
