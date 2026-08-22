-- Função: tokenize
-- Lógica: realiza a análise léxica da string de entrada, percorrendo os caracteres
-- um a um e agrupando-os em tokens com significado: números, símbolos, operadores e
-- parênteses. Espaços em branco são ignorados e caracteres não reconhecidos geram
-- erro para impedir parsing inválido.
local Number = require("Astros.sp.number")
local Symbol = require("Astros.sp.symbol")
local simplify = require("Astros.sp.simplify")

local function tokenize(str)
    local tokens = {}
    local i = 1
    while i <= #str do
        local c = str:sub(i, i)
        if c:match("%s") then
            i = i + 1
        elseif c:match("%d") then
            local num = str:match("^%d+%.?%d*", i)
            table.insert(tokens, {type = "number", value = tonumber(num)})
            i = i + #num
        elseif c:match("[%a_]") then
            local sym = str:match("^[%a_][%w_]*", i)
            table.insert(tokens, {type = "symbol", name = sym})
            i = i + #sym
        elseif c:match("[%+%-*%/%^%(%)]") then
            table.insert(tokens, {type = "op", value = c})
            i = i + 1
        else
            error("Caractere inválido na string: " .. c)
        end
    end
    return tokens
end

-- Função: sympify
-- Lógica: converte uma string matemática em uma AST simbólica por meio de parsing
-- recursivo descendente. A função quebra a expressão em tokens, reconhece a
-- precedência de operadores e monta a estrutura de árvore que representa a expressão
-- final, aplicada junto com simplificação para reduzir a expressão resultante.
local function sympify(str)
    local tokens = tokenize(str)
    local pos = 1

    local parse_expr, parse_term, parse_factor, parse_primary

    parse_primary = function()
        local tok = tokens[pos]
        if not tok then error("Fim inesperado da expressão") end
        if tok.type == "number" then
            pos = pos + 1
            return Number(tok.value)
        elseif tok.type == "symbol" then
            pos = pos + 1
            return Symbol(tok.name)
        elseif tok.type == "op" and tok.value == "(" then
            pos = pos + 1
            local node = parse_expr()
            if not tokens[pos] or tokens[pos].value ~= ")" then
                error("Esperado ')'")
            end
            pos = pos + 1
            return node
        elseif tok.type == "op" and tok.value == "-" then
            pos = pos + 1
            return -parse_primary()
        else
            error("Sintaxe inválida no token: " .. tostring(tok.value))
        end
    end

    parse_factor = function()
        local node = parse_primary()
        while tokens[pos] and tokens[pos].type == "op" and tokens[pos].value == "^" do
            pos = pos + 1
            local right = parse_primary()
            node = node ^ right
        end
        return node
    end

    parse_term = function()
        local node = parse_factor()
        while tokens[pos] and tokens[pos].type == "op" and (tokens[pos].value == "*" or tokens[pos].value == "/") do
            local op = tokens[pos].value
            pos = pos + 1
            local right = parse_factor()
            if op == "*" then node = node * right else node = node / right end
        end
        return node
    end

    parse_expr = function()
        local node = parse_term()
        while tokens[pos] and tokens[pos].type == "op" and (tokens[pos].value == "+" or tokens[pos].value == "-") do
            local op = tokens[pos].value
            pos = pos + 1
            local right = parse_term()
            if op == "+" then node = node + right else node = node - right end
        end
        return node
    end

    local ast = parse_expr()
    return simplify(ast)
end

return sympify
