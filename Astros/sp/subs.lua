-- Função: substituir_variaveis
-- Lógica: percorre a expressão simbólica e substitui cada variável pelo valor
-- informado no ambiente. O processo é recursivo, substituindo primeiro os filhos e
-- depois aplicando a operação correspondente aos resultados numéricos calculados.
local function subs(expr, env)
    if expr.type == "number" then
        return expr.value
    elseif expr.type == "symbol" then
        if env[expr.name] then
            return env[expr.name]
        else
            error("Valor para a variável '" .. expr.name .. "' não fornecido.")
        end
    elseif expr.type == "op" then
        local l = subs(expr.left, env)
        local r = subs(expr.right, env)
        if expr.op == "+" then return l + r
        elseif expr.op == "-" then return l - r
        elseif expr.op == "*" then return l * r
        elseif expr.op == "/" then return l / r
        elseif expr.op == "^" then return l ^ r
        end
    end
end

return subs
