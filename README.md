<p align="center">
  <img src="banner.png" alt="Projeto Astros Banner" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Lua-5.4.2-blue.svg" alt="Lua Version">
  <img src="https://img.shields.io/badge/Status-In%20Development-orange.svg" alt="Status">
</p>

<p align="center">
  <a href="#portugues">Português</a> •
  <a href="#english">English</a> •
  <a href="#espanol">Español</a>
</p>

---
# Projeto Astros maded by Javier Cadima

[Portugues](#portugues) | [English](#english) | [Espanol](#espanol)

---

## Portugues

Bem-vindo ao GIT do Projeto Astros!

O Project Astros e um projeto de um universitario que usa a Linguagem de Progrmacao Lua. como uma alternativa para o Sympy e o Numpy para pessoas amantes de lua e que sentem mais tranquilas ao programar em lua. a ideia surgiu apos mudanca de 50% Lua e 50% Python do Project Lambda para um 100% Python pela fato ou desconhecimento de bibliotecas numericas de lua. Observacoes biblioteca criada no Lua 5.4.2 Copyright (C) 1994-2020 Lua.org, PUC-Rio. Entao talvez nao funcione em versoes antigas ou posteriores ao Lua 5.4.2 seja livre para usar esta biblioteca. existem dois testes no repositorios nao documentados para testar e analisar a biblioteca

### Estrutura do Projeto

```text
astros/
├── init.lua
├── np/          -- Modulo Numerico (Vetores, Matrizes e Algebra Linear)
│   ├── core.lua
│   ├── array.lua
│   ├── linspace.lua
│   ├── eye.lua
│   ├── transpose.lua
│   ├── dot.lua
│   ├── det.lua
│   └── inv.lua
└── sp/          -- Modulo Simbolico (AST, Parsing, Simplificacao e Derivadas)
    ├── core.lua
    ├── symbol.lua
    ├── number.lua
    ├── simplify.lua
    ├── diff.lua
    ├── subs.lua
    └── sympify.lua

```

### Como Usar e Chamar as Funcoes

#### 1. Importando a Biblioteca

```lua
local Astros = require("astros")

```

#### 2. Modulo Numerico (Astros.np)

* Astros.np.array(data): Cria um objeto de vetor ou matriz a partir de uma tabela em Lua.

```lua
local v = Astros.np.array({1, 2, 3})            -- Vetor 1D
local A = Astros.np.array({{4, 2}, {1, 3}})    -- Matriz 2x2

```

* Astros.np.linspace(start, stop, num): Gera um vetor com num valores igualmente espacados no intervalo [start, stop].

```lua
local intervalo = Astros.np.linspace(0, 10, 5) -- [0, 2.5, 5, 7.5, 10]

```

* Astros.np.eye(n): Cria uma matriz identidade quadrada de dimensao n x n.

```lua
local I = Astros.np.eye(3)

```

* Astros.np.transpose(A): Retorna a transposta de uma matriz A.

```lua
local A_trans = Astros.np.transpose(A)

```

* Astros.np.dot(A, B): Calcula a multiplicacao entre duas matrizes ou o produto escalar de dois vetores.

```lua
local B = Astros.np.array({{1, 0}, {2, 1}})
local C = Astros.np.dot(A, B)

```

* Astros.np.det(A): Calcula o determinante de uma matriz quadrada A utilizando Eliminacao de Gauss.

```lua
local det_A = Astros.np.det(A)
print("Determinante:", det_A)

```

* Astros.np.inv(A): Retorna a matriz inversa A^-1 atraves do algoritmo de Gauss-Jordan.

```lua
local A_inv = Astros.np.inv(A)

```

#### 3. Modulo Simbolico (Astros.sp)

* Astros.sp.Symbol(name) & Astros.sp.Number(val): Cria nos base da Arvore de Sintaxe Abstrata (AST) para variaveis e constantes.

```lua
local x = Astros.sp.Symbol("x")
local expr = x^3 + 2*x

```

* Astros.sp.sympify(str): Converte uma string contendo uma expressao matematica diretamente para uma AST simbolica.

```lua
local f = Astros.sp.sympify("x^2 + 3*x + 5")

```

* Astros.sp.simplify(expr): Aplica regras algebricas de simplificacao na arvore de expressao.

```lua
local simples = Astros.sp.simplify(x * 1 + 0) -- Retorna x

```

* Astros.sp.diff(expr, var): Executa a derivacao simbolica da expressao em relacao a variavel informada.

```lua
local df = Astros.sp.diff(expr, "x")
print("Derivada:", df) -- Exibe: ((3 * (x ^ 2)) + 2)

```

* Astros.sp.integrate(expr, var[, inferior, superior]): Calcula primitivas simbolicas de polinomios e, quando os dois limites numericos sao informados, calcula a integral definida.

```lua
local primitiva = Astros.sp.integrate(expr, "x")
local area = Astros.sp.integrate(Astros.sp.sympify("x^2"), "x", 0, 3)

```

* Astros.sp.limit(expr, var, ponto[, direcao]): Estima o limite numericamente por substituicao ou por aproximacao lateral. A direcao pode ser `"both"` (padrao), `"left"` ou `"right"`.

```lua
local valor = Astros.sp.limit(Astros.sp.sympify("(x^2 - 1) / (x - 1)"), "x", 1)

```

* Astros.sp.subs(expr, env): Substitui as variaveis simbolicas por valores numericos e calcula o resultado final.

```lua
local resultado = Astros.sp.subs(expr, {x = 2})
print("Resultado para x = 2:", resultado)

```

---

## English

Welcome to the Project Astros Git repository!

Project Astros is a project developed by a university student using the Lua Programming Language as an alternative to SymPy and NumPy for Lua enthusiasts who feel more comfortable programming in Lua. The idea arose after switching Project Lambda from 50% Lua and 50% Python to 100% Python due to the lack or unawareness of numerical libraries in Lua.

Notes: Library created in Lua 5.4.2 (Copyright (C) 1994-2020 Lua.org, PUC-Rio). Therefore, it may not work properly in older versions or versions after Lua 5.4.2. Feel free to use this library! There are two undocumented test files in the repository to analyze and test the library.

### Project Structure

```text
astros/
├── init.lua
├── np/          -- Numerical Module (Vectors, Matrices & Linear Algebra)
│   ├── core.lua
│   ├── array.lua
│   ├── linspace.lua
│   ├── eye.lua
│   ├── transpose.lua
│   ├── dot.lua
│   ├── det.lua
│   └── inv.lua
└── sp/          -- Symbolic Module (AST, Parsing, Simplification & Derivatives)
    ├── core.lua
    ├── symbol.lua
    ├── number.lua
    ├── simplify.lua
    ├── diff.lua
    ├── subs.lua
    └── sympify.lua

```

### Usage and Function Calls

#### 1. Importing the Library

```lua
local Astros = require("astros")

```

#### 2. Numerical Module (Astros.np)

* Astros.np.array(data): Creates a vector or matrix object from a Lua table.

```lua
local v = Astros.np.array({1, 2, 3})            -- 1D Vector
local A = Astros.np.array({{4, 2}, {1, 3}})    -- 2x2 Matrix

```

* Astros.np.linspace(start, stop, num): Generates a vector with num evenly spaced values over the interval [start, stop].

```lua
local range = Astros.np.linspace(0, 10, 5) -- [0, 2.5, 5, 7.5, 10]

```

* Astros.np.eye(n): Creates an n x n square identity matrix.

```lua
local I = Astros.np.eye(3)

```

* Astros.np.transpose(A): Returns the transpose of a matrix A.

```lua
local A_trans = Astros.np.transpose(A)

```

* Astros.np.dot(A, B): Calculates matrix multiplication or dot product of vectors.

```lua
local B = Astros.np.array({{1, 0}, {2, 1}})
local C = Astros.np.dot(A, B)

```

* Astros.np.det(A): Computes the determinant of a square matrix A using Gaussian Elimination.

```lua
local det_A = Astros.np.det(A)
print("Determinant:", det_A)

```

* Astros.np.inv(A): Returns the inverse matrix A^-1 using Gauss-Jordan elimination.

```lua
local A_inv = Astros.np.inv(A)

```

#### 3. Symbolic Module (Astros.sp)

* Astros.sp.Symbol(name) & Astros.sp.Number(val): Creates AST leaf nodes for variables and constants.

```lua
local x = Astros.sp.Symbol("x")
local expr = x^3 + 2*x

```

* Astros.sp.sympify(str): Parses a string containing a mathematical expression directly into a symbolic AST.

```lua
local f = Astros.sp.sympify("x^2 + 3*x + 5")

```

* Astros.sp.simplify(expr): Applies algebraic reduction rules to the expression tree.

```lua
local simple = Astros.sp.simplify(x * 1 + 0) -- Returns x

```

* Astros.sp.diff(expr, var): Performs symbolic differentiation on the expression with respect to the given variable.

```lua
local df = Astros.sp.diff(expr, "x")
print("Derivative:", df) -- Output: ((3 * (x ^ 2)) + 2)

```

* Astros.sp.integrate(expr, var[, lower, upper]): Computes symbolic polynomial antiderivatives, or a definite integral when both numeric bounds are given.
* Astros.sp.limit(expr, var, point[, direction]): Estimates a limit by substitution or numerical one-sided approximation. Direction can be `"both"` (default), `"left"`, or `"right"`.

* Astros.sp.subs(expr, env): Substitutes symbolic variables with numerical values and evaluates the result.

```lua
local result = Astros.sp.subs(expr, {x = 2})
print("Result for x = 2:", result)

```

---

## Espanol

Bienvenido al GIT del Proyecto Astros!

Project Astros es un proyecto de un estudiante universitario que utiliza el lenguaje de programacion Lua como una alternativa a SymPy y NumPy para los amantes de Lua que se sienten mas comodos programando en Lua. La idea surgio tras el cambio de 50% Lua y 50% Python del Project Lambda a 100% Python debido a la falta o al desconocimiento de bibliotecas numericas en Lua.

Observaciones: biblioteca creada en Lua 5.4.2 (Copyright (C) 1994-2020 Lua.org, PUC-Rio). Por lo tanto, es posible que no funcione en versiones antiguas o posteriores a Lua 5.4.2. Sientete libre de usar esta biblioteca! Existen dos pruebas no documentadas en el repositorio para probar y analizar la biblioteca.

### Estructura del Proyecto

```text
astros/
├── init.lua
├── np/          -- Modulo Numerico (Vectores, Matrices y Algebra Lineal)
│   ├── core.lua
│   ├── array.lua
│   ├── linspace.lua
│   ├── eye.lua
│   ├── transpose.lua
│   ├── dot.lua
│   ├── det.lua
│   └── inv.lua
└── sp/          -- Modulo Simbolico (AST, Parsing, Simplificacion y Derivadas)
    ├── core.lua
    ├── symbol.lua
    ├── number.lua
    ├── simplify.lua
    ├── diff.lua
    ├── subs.lua
    └── sympify.lua

```

### Como Usar y Llamar a las Funciones

#### 1. Importando la Biblioteca

```lua
local Astros = require("astros")

```

#### 2. Modulo Numerico (Astros.np)

* Astros.np.array(data): Crea un objeto de vector o matriz a partir de una tabla de Lua.

```lua
local v = Astros.np.array({1, 2, 3})            -- Vector 1D
local A = Astros.np.array({{4, 2}, {1, 3}})    -- Matriz 2x2

```

* Astros.np.linspace(start, stop, num): Genera un vector con num valores equiespaciados en el intervalo [start, stop].

```lua
local intervalo = Astros.np.linspace(0, 10, 5) -- [0, 2.5, 5, 7.5, 10]

```

* Astros.np.eye(n): Crea una matriz identidad cuadrada de dimension n x n.

```lua
local I = Astros.np.eye(3)

```

* Astros.np.transpose(A): Devuelve la traspuesta de una matriz A.

```lua
local A_trans = Astros.np.transpose(A)

```

* Astros.np.dot(A, B): Calcula la multiplicacion entre dos matrices o el producto escalar de dos vectores.

```lua
local B = Astros.np.array({{1, 0}, {2, 1}})
local C = Astros.np.dot(A, B)

```

* Astros.np.det(A): Calcula el determinante de una matriz cuadrada A utilizando Eliminacion de Gauss.

```lua
local det_A = Astros.np.det(A)
print("Determinante:", det_A)

```

* Astros.np.inv(A): Devuelve la matriz inversa A^-1 mediante el algoritmo de Gauss-Jordan.

```lua
local A_inv = Astros.np.inv(A)

```

#### 3. Modulo Simbolico (Astros.sp)

* Astros.sp.Symbol(name) & Astros.sp.Number(val): Crea nodos hoja en el Arbol de Sintaxis Abstracta (AST) para variables y constantes.

```lua
local x = Astros.sp.Symbol("x")
local expr = x^3 + 2*x

```

* Astros.sp.sympify(str): Convierte una cadena que contiene una expresion matematica directamente en una AST simbolica.

```lua
local f = Astros.sp.sympify("x^2 + 3*x + 5")

```

* Astros.sp.simplify(expr): Aplica reglas algebraicas de simplificacion en el arbol de expresion.

```lua
local simple = Astros.sp.simplify(x * 1 + 0) -- Devuelve x

```

* Astros.sp.diff(expr, var): Realiza la derivacion simbolica de la expresion con respecto a la variable dada.

```lua
local df = Astros.sp.diff(expr, "x")
print("Derivada:", df) -- Salida: ((3 * (x ^ 2)) + 2)

```

* Astros.sp.integrate(expr, var[, inferior, superior]): Calcula primitivas simbolicas de polinomios o una integral definida cuando se indican ambos limites numericos.
* Astros.sp.limit(expr, var, punto[, direccion]): Estima el limite por sustitucion o aproximacion numerica lateral. La direccion puede ser `"both"` (predeterminada), `"left"` o `"right"`.

* Astros.sp.subs(expr, env): Sustituye las variables simbolicas por valores numericos y calcula el resultado.

```lua
local resultado = Astros.sp.subs(expr, {x = 2})
print("Resultado para x = 2:", resultado)

```

```

```
