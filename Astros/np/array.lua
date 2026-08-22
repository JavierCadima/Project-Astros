-- Função: criar_matriz_ou_vetor
-- Lógica: encapsula a criação de uma estrutura de vetor ou matriz usando o núcleo
-- numérico do projeto. A função recebe um conjunto de dados brutos e delega a
-- inicialização detalhada para MatrixCore.new, mantendo a API pública simples e
-- consistente para uso em outros módulos.
local MatrixCore = require("Astros.np.core")

return function(data)
    return MatrixCore.new(data)
end
