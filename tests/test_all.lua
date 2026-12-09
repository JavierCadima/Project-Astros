package.path = "../?.lua;../?/init.lua;./?.lua;./?/init.lua;" .. package.path

local Astros = require("Astros")
local passed = 0
local failed = 0

local function fail(message)
    error(message, 2)
end

local function equal(actual, expected, message)
    if actual ~= expected then
        fail((message or "values differ") .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
    end
end

local function close(actual, expected, message)
    if math.abs(actual - expected) > 1e-10 then
        fail((message or "values differ") .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
    end
end

local function expect_error(callback, message)
    local ok = pcall(callback)
    if ok then fail(message or "expected an error") end
end

local function test(name, callback)
    local ok, message = pcall(callback)
    if ok then
        passed = passed + 1
        print("PASS " .. name)
    else
        failed = failed + 1
        print("FAIL " .. name .. ": " .. tostring(message))
    end
end

local function vector_values(value, expected, message)
    equal(value.type, "vector", message .. " type")
    equal(#value.data, #expected, message .. " length")
    for i = 1, #expected do equal(value.data[i], expected[i], message .. " item " .. i) end
end

local function matrix_values(value, expected, message)
    equal(value.type, "matrix", message .. " type")
    equal(value.rows, #expected, message .. " rows")
    equal(value.cols, #expected[1], message .. " cols")
    for i = 1, #expected do
        for j = 1, #expected[i] do
            equal(value.data[i][j], expected[i][j], message .. " item " .. i .. "," .. j)
        end
    end
end

local function matrix_close(value, expected, message)
    equal(value.type, "matrix", message .. " type")
    equal(value.rows, #expected, message .. " rows")
    equal(value.cols, #expected[1], message .. " cols")
    for i = 1, #expected do
        for j = 1, #expected[i] do
            close(value.data[i][j], expected[i][j], message .. " item " .. i .. "," .. j)
        end
    end
end

test("np.array creates vectors and matrices", function()
    vector_values(Astros.np.array({1, 2, 3}), {1, 2, 3}, "vector")
    matrix_values(Astros.np.array({{1, 2}, {3, 4}}), {{1, 2}, {3, 4}}, "matrix")
end)

test("np.array stringifies values", function()
    equal(tostring(Astros.np.array({1, 2})), "[1, 2]", "vector string")
    equal(tostring(Astros.np.array({{1, 2}, {3, 4}})), "[\n  [1, 2]\n  [3, 4]\n]", "matrix string")
end)

test("np.linspace creates an evenly spaced vector", function()
    vector_values(Astros.np.linspace(0, 1, 5), {0, 0.25, 0.5, 0.75, 1}, "linspace")
end)

test("np.eye creates an identity matrix", function()
    matrix_values(Astros.np.eye(3), {{1, 0, 0}, {0, 1, 0}, {0, 0, 1}}, "eye")
end)

test("matrix addition and scalar multiplication work", function()
    local matrix = Astros.np.array({{1, 2}, {3, 4}})
    matrix_values(matrix + matrix, {{2, 4}, {6, 8}}, "addition")
    matrix_values(2 * matrix, {{2, 4}, {6, 8}}, "left multiplication")
    matrix_values(matrix * 2, {{2, 4}, {6, 8}}, "right multiplication")
    vector_values(Astros.np.array({1, 2}) + Astros.np.array({3, 4}), {4, 6}, "vector addition")
end)

test("np.transpose transposes a matrix", function()
    matrix_values(Astros.np.transpose(Astros.np.array({{1, 2, 3}, {4, 5, 6}})), {{1, 4}, {2, 5}, {3, 6}}, "transpose")
    expect_error(function() Astros.np.transpose(Astros.np.array({1, 2})) end, "transpose should reject vectors")
end)

test("np.dot computes vector and matrix products", function()
    equal(Astros.np.dot(Astros.np.array({1, 2, 3}), Astros.np.array({4, 5, 6})), 32, "vector dot")
    matrix_values(Astros.np.dot(Astros.np.array({{1, 2}, {3, 4}}), Astros.np.array({{5, 6}, {7, 8}})), {{19, 22}, {43, 50}}, "matrix dot")
    expect_error(function() Astros.np.dot(Astros.np.array({{1, 2}}), Astros.np.array({{1, 2}})) end, "dot should reject incompatible matrices")
end)

test("np.det computes determinants", function()
    close(Astros.np.det(Astros.np.array({{4, 7}, {2, 6}})), 10, "determinant")
    close(Astros.np.det(Astros.np.array({{1, 2}, {2, 4}})), 0, "singular determinant")
    expect_error(function() Astros.np.det(Astros.np.array({{1, 2, 3}})) end, "det should reject non-square matrices")
end)

test("np.inv computes matrix inverses", function()
    local matrix = Astros.np.array({{4, 7}, {2, 6}})
    local inverse = Astros.np.inv(matrix)
    matrix_close(inverse, {{0.6, -0.7}, {-0.2, 0.4}}, "inverse")
    expect_error(function() Astros.np.inv(Astros.np.array({{1, 2}, {2, 4}})) end, "inv should reject singular matrices")
end)

test("sp.Symbol and sp.Number create expressions", function()
    equal(tostring(Astros.sp.Symbol("x")), "x", "symbol")
    equal(tostring(Astros.sp.Number(3)), "3", "number")
    equal(tostring(Astros.sp.Symbol("x") + Astros.sp.Number(2)), "(x + 2)", "expression")
end)

test("sp.simplify reduces arithmetic", function()
    local x = Astros.sp.Symbol("x")
    equal(tostring(Astros.sp.simplify(x + Astros.sp.Number(0))), "x", "add zero")
    equal(tostring(Astros.sp.simplify(x * Astros.sp.Number(1))), "x", "multiply one")
    equal(tostring(Astros.sp.simplify(x * Astros.sp.Number(0))), "0", "multiply zero")
    equal(tostring(Astros.sp.simplify(Astros.sp.Number(2) + Astros.sp.Number(3))), "5", "constant fold")
end)

test("sp.sympify and sp.parse parse expressions", function()
    equal(tostring(Astros.sp.sympify("2 + 3 * x")), "(2 + (3 * x))", "sympify")
    equal(tostring(Astros.sp.parse("x^2")), "(x ^ 2)", "parse alias")
    expect_error(function() Astros.sp.sympify("x + @") end, "parser should reject invalid characters")
    expect_error(function() Astros.sp.sympify("(x + 1") end, "parser should reject missing parenthesis")
end)

test("sp.subs evaluates expressions", function()
    local expression = Astros.sp.sympify("x^2 + 2*x + 1")
    equal(Astros.sp.subs(expression, {x = 3}), 16, "substitution")
    expect_error(function() Astros.sp.subs(Astros.sp.Symbol("x"), {}) end, "subs should require every variable")
end)

test("sp.diff differentiates supported operators", function()
    local x = Astros.sp.Symbol("x")
    equal(tostring(Astros.sp.diff(x, "x")), "1", "symbol derivative")
    equal(tostring(Astros.sp.diff(Astros.sp.sympify("x^3 + 2*x"), x)), "((3 * (x ^ 2)) + 2)", "polynomial derivative")
    equal(Astros.sp.subs(Astros.sp.diff(Astros.sp.sympify("x / 2"), x), {x = 8}), 0.5, "quotient derivative")
    expect_error(function() Astros.sp.diff(Astros.sp.sympify("x^y"), x) end, "diff should reject variable exponents")
end)

test("sp.integrate computes primitives and definite integrals", function()
    local expression = Astros.sp.sympify("x^2 + 2*x + 1")
    local primitive = Astros.sp.integrate(expression, "x")
    close(Astros.sp.subs(primitive, {x = 2}), 26 / 3, "primitive evaluation")
    close(Astros.sp.integrate(Astros.sp.sympify("x^2"), "x", 0, 3), 9, "definite integral")
    close(Astros.sp.integrate(Astros.sp.sympify("3*x"), "x", 1, 2), 4.5, "constant multiple")
    expect_error(function() Astros.sp.integrate(Astros.sp.sympify("x^-1"), "x") end, "integrate should reject unsupported logarithmic primitive")
end)

test("sp.limit evaluates direct and one-sided limits", function()
    local x_squared = Astros.sp.sympify("x^2")
    equal(Astros.sp.limit(x_squared, "x", 3), 9, "direct substitution")

    local removable = Astros.sp.sympify("(x^2 - 1) / (x - 1)")
    close(Astros.sp.limit(removable, "x", 1), 2, "bilateral removable discontinuity")
    close(Astros.sp.limit(removable, "x", 1, "left"), 2, "left-hand limit")
    close(Astros.sp.limit(removable, "x", 1, "right"), 2, "right-hand limit")
    expect_error(function() Astros.sp.limit(Astros.sp.sympify("1 / x"), "x", 0) end, "limit should reject a divergent bilateral limit")
    expect_error(function() Astros.sp.limit(x_squared, "x", 0, "above") end, "limit should reject invalid directions")
end)

print(string.format("\n%d tests passed, %d failed", passed, failed))
if failed > 0 then os.exit(1) end