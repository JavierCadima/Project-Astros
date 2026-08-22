-- Função: derivar_expressao
-- Lógica: aplica as regras básicas de diferenciação sobre a árvore simbólica da
-- expressão. Cada nó é derivado recursivamente; constantes viram zero, variáveis
-- iguais à variável alvo viram um, e as operações aritméticas são transformadas
-- conforme as regras do cálculo diferencial.
local function diff(expr, var)
    local var_name = type(var) == "string" and var or var.name
    local Number = require("Astros.sp.number")
    local simplify = require("Astros.sp.simplify")

    if expr.type == "number" then
        return Number(0)
    elseif expr.type == "symbol" then
        if expr.name == var_name then
            return Number(1)
        else
            return Number(0)
        end
    elseif expr.type == "op" then
        local u = expr.left
        local v = expr.right
        local du = diff(u, var_name)
        local dv = diff(v, var_name)

        if expr.op == "+" then
            return simplify(du + dv)
        elseif expr.op == "-" then
            return simplify(du - dv)
        elseif expr.op == "*" then
            return simplify((du * v) + (u * dv))
        elseif expr.op == "/" then
            return simplify(((du * v) - (u * dv)) / (v ^ 2))
        elseif expr.op == "^" then
            if v.type == "number" then
                local n = v.value
                return simplify(v * (u ^ (n - 1)) * du)
            else
                error("Derivada com expoente não constante ainda não suportada.")
            end
        end
    end
end

return diff
