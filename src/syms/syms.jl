using Symbolics
using Plots

@variables a b x

#a + a

expr = (x + a) * (x + b)

expand(expr)

substitute(expr, Dict(a => 1, b => 2))
substitute(expr, Dict(a => 1, b => 2, x => 3))

D = Differential(x)

expand_derivatives(D(x^2 + a*x))

expand_derivatives(D(expr))

Symbolics.solve_for(a*x + b ~ 0, x)

f = build_function(expr, x, a, b; expression = Val{false})
f(3, 1, 2)
f(30, 10, 22)

xs = -10:0.2:10
ys = [f(x, 2, -3) for x in xs]
plot(xs, ys)

