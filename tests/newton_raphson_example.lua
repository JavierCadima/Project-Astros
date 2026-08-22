-- Newton-Raphson example using the Astros symbolic math API.
-- Run from this directory with: lua newton_raphson_example.lua
package.path = "../?.lua;../?/init.lua;./?.lua;./?/init.lua;" .. package.path

local Astros = require("Astros")

local function newton_raphson_solver(func_str, guess, tolerance)
    local expression = Astros.sp.sympify(func_str)
    local x = Astros.sp.Symbol("x")
    local derivative = Astros.sp.diff(expression, x)
    local current = tonumber(guess)
    local tol = tonumber(tolerance)
    local max_iterations = 100

    if not current or not tol or tol <= 0 then
        return nil, "guess and tolerance must be valid numbers"
    end

    for iteration = 0, max_iterations - 1 do
        local value = Astros.sp.subs(expression, {x = current})
        local slope = Astros.sp.subs(derivative, {x = current})

        if math.abs(value) < tol then
            return current, iteration
        end

        if slope == 0 then
            return nil, "derivative is zero"
        end

        current = current - value / slope
    end

    return nil, "maximum number of iterations reached"
end

local root, iterations = newton_raphson_solver("x^2 - 4", 3, 1e-10)
if root then
    print(string.format("root = %.10f (%d iterations)", root, iterations))
else
    error(iterations)
end

return newton_raphson_solver