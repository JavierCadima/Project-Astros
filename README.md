# Project Astros
# Projeto Astros 🚀

> **Aviso:** Mantenha os arquivos do projeto dentro da pasta `astros/` no seu diretório para que os `require` funcionem corretamente.

Bem-vindo ao GIT do Projeto Astros!

O Project Astros é um projeto de um universitário que usa a Linguagem de Programação Lua como uma alternativa para o SymPy e o NumPy para pessoas amantes de Lua e que se sentem mais tranquilas ao programar em Lua. A ideia surgiu após a mudança de 50% Lua e 50% Python do Project Lambda para 100% Python pelo fato ou desconhecimento de bibliotecas numéricas de Lua.

Observações: biblioteca criada no Lua 5.4.2 (Copyright (C) 1994-2020 Lua.org, PUC-Rio). Então talvez não funcione em versões antigas ou posteriores ao Lua 5.4.2. Seja livre para usar esta biblioteca! Existem dois testes no repositório não documentados para testar e analisar a biblioteca.

---

## 📦 Estrutura do Projeto

```text
astros/
├── init.lua
├── np/          -- Módulo Numérico (Vetores, Matrizes e Álgebra Linear)
│   ├── core.lua
│   ├── array.lua
│   ├── linspace.lua
│   ├── eye.lua
│   ├── transpose.lua
│   ├── dot.lua
│   ├── det.lua
│   └── inv.lua
└── sp/          -- Módulo Simbólico (AST, Parsing, Simplificação e Derivadas)
    ├── core.lua
    ├── symbol.lua
    ├── number.lua
    ├── simplify.lua
    ├── diff.lua
    ├── subs.lua
    └── sympify.lua
