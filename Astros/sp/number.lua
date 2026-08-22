-- Função: criar_numero_simbólico
-- Lógica: converte um valor numérico comum em um objeto de expressão simbólica.
-- Isso permite tratar constantes e termos matemáticos de forma uniforme dentro da
-- árvore da AST, preservando a mesma interface das variáveis e das operações.
local Expr = require("Astros.sp.core")

return function(val)
    return setmetatable({type = "number", value = val}, Expr)
end
