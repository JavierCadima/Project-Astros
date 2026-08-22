-- Função: simplificar_expressao
-- Lógica: reduz a árvore simbólica aplicando regras algébricas básicas. A função
-- simplifica recursivamente os filhos, elimina zeros e uns, combina termos numéricos
-- e devolve uma forma mais compacta da expressão sem perder o significado original.
local Expr = require("Astros.sp.core")

local function simplify(expr)
    if expr.type == "symbol" or expr.type == "number" then
        return expr
    end

    local Number = require("Astros.sp.number")
    local l = simplify(expr.left)
    local r = simplify(expr.right)

    if expr.op == "+" then
        if l.type == "number" and l.value == 0 then return r end
        if r.type == "number" and r.value == 0 then return l end
        if l.type == "number" and r.type == "number" then return Number(l.value + r.value) end
    elseif expr.op == "-" then
        if r.type == "number" and r.value == 0 then return l end
        if l.type == "number" and r.type == "number" then return Number(l.value - r.value) end
    elseif expr.op == "*" then
        if (l.type == "number" and l.value == 0) or (r.type == "number" and r.value == 0) then
            return Number(0)
        end
        if l.type == "number" and l.value == 1 then return r end
        if r.type == "number" and r.value == 1 then return l end
        if l.type == "number" and r.type == "number" then return Number(l.value * r.value) end
    elseif expr.op == "^" then
        if r.type == "number" and r.value == 0 then return Number(1) end
        if r.type == "number" and r.value == 1 then return l end
        if l.type == "number" and r.type == "number" then return Number(l.value ^ r.value) end
    end

    return Expr.make_node(expr.op, l, r)
end

return simplify
