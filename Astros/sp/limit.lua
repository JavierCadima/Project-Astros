local subs = require("Astros.sp.subs")

local function variable_name(var)
    if type(var) == "string" then return var end
    if type(var) == "table" and var.type == "symbol" then return var.name end
    error("A variável do limite deve ser um nome ou símbolo.")
end

local function is_finite(value)
    return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

local function evaluate(expr, var_name, value)
    local result = subs(expr, {[var_name] = value})
    if is_finite(result) then return result end
    return nil
end

local function one_sided_limit(expr, var_name, at, direction)
    local previous
    local latest
    local scale = math.max(1, math.abs(at))

    for exponent = 2, 7 do
        local offset = scale * 10 ^ (-exponent)
        local point = direction == "left" and at - offset or at + offset
        local current = evaluate(expr, var_name, point)
        if current == nil then
            previous = nil
            latest = nil
        else
            previous, latest = latest, current
        end
    end

    if previous == nil or latest == nil then
        error("Não foi possível estimar um limite finito pela " .. direction .. ".")
    end
    local tolerance = 1e-4 * math.max(1, math.abs(latest), math.abs(previous))
    if math.abs(latest - previous) > tolerance then
        error("Não foi possível estimar um limite finito pela " .. direction .. ".")
    end

    -- Extrapola os dois pontos mais próximos para reduzir o erro de truncamento.
    local estimate = (10 * latest - previous) / 9
    if not is_finite(estimate) then
        error("Não foi possível estimar um limite finito pela " .. direction .. ".")
    end
    return estimate
end

local function limit(expr, var, at, direction)
    if type(expr) ~= "table" or (expr.type ~= "number" and expr.type ~= "symbol" and expr.type ~= "op") then
        error("O limite espera uma expressão simbólica.")
    end
    if type(at) ~= "number" or not is_finite(at) then
        error("O ponto do limite deve ser um número finito.")
    end

    local var_name = variable_name(var)
    direction = direction or "both"
    if direction ~= "both" and direction ~= "left" and direction ~= "right" then
        error("A direção do limite deve ser 'both', 'left' ou 'right'.")
    end

    local at_value = evaluate(expr, var_name, at)
    if at_value ~= nil then return at_value end

    if direction == "left" or direction == "right" then
        return one_sided_limit(expr, var_name, at, direction)
    end

    local left = one_sided_limit(expr, var_name, at, "left")
    local right = one_sided_limit(expr, var_name, at, "right")
    local tolerance = 1e-6 * math.max(1, math.abs(left), math.abs(right))
    if math.abs(left - right) > tolerance then
        error("Os limites laterais não coincidem; o limite bilateral não existe.")
    end
    return (left + right) / 2
end

return limit
