-- Função: criar_simbolo
-- Lógica: transforma um nome textual em um símbolo matemático dentro do sistema de
-- expressões. O símbolo mantém apenas o identificador e a marcação de tipo, sendo
-- usado como nó da árvore representativa da expressão.
local Expr = require("Astros.sp.core")

return function(name)
    return setmetatable({type = "symbol", name = name}, Expr)
end
