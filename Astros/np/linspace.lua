-- Função: gerar_espaco_linear
-- Lógica: cria um vetor com valores igualmente espaçados entre dois extremos.
-- O algoritmo calcula o passo por divisão uniforme do intervalo e preenche as
-- posições do vetor recorrendo à progressão aritmética em que cada elemento se
-- desloca por uma quantidade constante em relação ao anterior.
local MatrixCore = require("Astros.np.core")

return function(start_val, stop_val, num)
    local result = {}
    local step = (stop_val - start_val) / (num - 1)
    for i = 1, num do
        result[i] = start_val + (i - 1) * step
    end
    return MatrixCore.new(result, "vector")
end
