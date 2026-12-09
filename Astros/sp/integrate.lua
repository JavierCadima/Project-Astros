local Number = require("Astros.sp.number")
local Symbol = require("Astros.sp.symbol")
local simplify = require("Astros.sp.simplify")
local subs = require("Astros.sp.subs")

local function variable_name(var)
    if type(var) == "string" then return var end
    if type(var) == "table" and var.type == "symbol" then return var.name end
    error("A variável de integração deve ser um nome ou símbolo.")
end

local function is_independent(expr, var_name)
    if expr.type == "number" then
        return true
    elseif expr.type == "symbol" then
        return expr.name ~= var_name
    elseif expr.type == "op" then
        return is_independent(expr.left, var_name) and is_independent(expr.right, var_name)
    end
    error("Expressão simbólica inválida.")
end

local function antiderivative(expr, var_name, variable)
    if expr.type == "number" then
        return expr * variable
    elseif expr.type == "symbol" then
        if expr.name == var_name then
            return (variable ^ 2) / Number(2)
        end
        return expr * variable
    elseif expr.type ~= "op" then
        error("Expressão simbólica inválida.")
    end

    local left, right = expr.left, expr.right
    if expr.op == "+" then
        return simplify(antiderivative(left, var_name, variable) + antiderivative(right, var_name, variable))
    elseif expr.op == "-" then
        return simplify(antiderivative(left, var_name, variable) - antiderivative(right, var_name, variable))
    elseif expr.op == "*" then
        if is_independent(left, var_name) then
            return simplify(left * antiderivative(right, var_name, variable))
        elseif is_independent(right, var_name) then
            return simplify(antiderivative(left, var_name, variable) * right)
        end
        error("A integração de produtos com duas partes variáveis ainda não é suportada.")
    elseif expr.op == "/" then
        if is_independent(right, var_name) then
            return simplify(antiderivative(left, var_name, variable) / right)
        end
        error("A integração com denominador variável ainda não é suportada.")
    elseif expr.op == "^" then
        if left.type == "symbol" and left.name == var_name and right.type == "number" then
            local exponent = right.value
            if exponent == -1 then
                error("A integral de x^-1 requer logaritmo, ainda não suportado.")
            end
            return simplify((variable ^ Number(exponent + 1)) / Number(exponent + 1))
        end
        error("A integração de potências não suportadas ainda não é suportada.")
    end

    error("Operador não suportado na integração: " .. tostring(expr.op))
end

local function integrate(expr, var, lower, upper)
    if type(expr) ~= "table" or (expr.type ~= "number" and expr.type ~= "symbol" and expr.type ~= "op") then
        error("A integração espera uma expressão simbólica.")
    end
    local var_name = variable_name(var)
    local variable = Symbol(var_name)
    local result = antiderivative(expr, var_name, variable)

    if lower == nil and upper == nil then
        return result
    end
    if type(lower) ~= "number" or type(upper) ~= "number" then
        error("A integral definida exige limites inferior e superior numéricos.")
    end
    if lower ~= lower or upper ~= upper or lower == math.huge or lower == -math.huge or upper == math.huge or upper == -math.huge then
        error("Os limites da integral definida devem ser números finitos.")
    end

    local upper_value = subs(result, {[var_name] = upper})
    local lower_value = subs(result, {[var_name] = lower})
    return upper_value - lower_value
end

return integrate
