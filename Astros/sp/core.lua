local Expr = {}
Expr.__index = Expr

-- Função: Expr.make_node
-- Lógica: cria um nó de operação simbólica para representar expressões matemáticas em
-- árvore. Quando os operandos são números puros, eles são convertidos em objetos de
-- expressão para manter uma estrutura uniforme e permitir operações recursivas sobre
-- a AST.
function Expr.make_node(op, left, right)
    local Number = require("Astros.sp.number")
    if type(left) == "number" then left = Number(left) end
    if type(right) == "number" then right = Number(right) end
    return setmetatable({type = "op", op = op, left = left, right = right}, Expr)
end

-- Função: Expr.__add
-- Lógica: encapsula a soma entre expressões em um nó binário com operador "+".
Expr.__add = function(a, b) return Expr.make_node("+", a, b) end

-- Função: Expr.__sub
-- Lógica: encapsula a subtração entre expressões em um nó binário com operador "-".
Expr.__sub = function(a, b) return Expr.make_node("-", a, b) end

-- Função: Expr.__mul
-- Lógica: encapsula a multiplicação entre expressões em um nó binário com operador "*".
Expr.__mul = function(a, b) return Expr.make_node("*", a, b) end

-- Função: Expr.__div
-- Lógica: encapsula a divisão entre expressões em um nó binário com operador "/".
Expr.__div = function(a, b) return Expr.make_node("/", a, b) end

-- Função: Expr.__pow
-- Lógica: encapsula a potenciação entre expressões em um nó binário com operador "^".
Expr.__pow = function(a, b) return Expr.make_node("^", a, b) end

-- Função: Expr.__unm
-- Lógica: representa o sinal negativo de uma expressão como multiplicação por -1,
-- preservando a estrutura da AST e permitindo a manipulação simbólica uniforme.
Expr.__unm = function(a) 
    local Number = require("Astros.sp.number")
    return Expr.make_node("*", Number(-1), a) 
end

-- Função: Expr:__tostring
-- Lógica: transforma a árvore de expressão em uma string legível, mostrando símbolos,
-- valores numéricos e operadores em forma de expressão matemática, útil para depuração
-- e apresentação do resultado simbólico.
function Expr:__tostring()
    if self.type == "symbol" then
        return self.name
    elseif self.type == "number" then
        return tostring(self.value)
    elseif self.type == "op" then
        return "(" .. tostring(self.left) .. " " .. self.op .. " " .. tostring(self.right) .. ")"
    end
end

return Expr
