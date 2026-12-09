-- MathEngine Modular Initialization
local MathEngine = {}

MathEngine.np = {
    array     = require("Astros.np.array"),
    linspace  = require("Astros.np.linspace"),
    eye       = require("Astros.np.eye"),
    transpose = require("Astros.np.transpose"),
    dot       = require("Astros.np.dot"),
    det       = require("Astros.np.det"),
    inv       = require("Astros.np.inv")
}

MathEngine.sp = {
    Symbol   = require("Astros.sp.symbol"),
    Number   = require("Astros.sp.number"),
    simplify = require("Astros.sp.simplify"),
    diff     = require("Astros.sp.diff"),
    integrate = require("Astros.sp.integrate"),
    limit     = require("Astros.sp.limit"),
    subs      = require("Astros.sp.subs"),
    sympify   = require("Astros.sp.sympify"),
    parse     = require("Astros.sp.sympify")
}

return MathEngine
