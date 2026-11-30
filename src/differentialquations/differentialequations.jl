using DifferentialEquations
using Plots

f1(u, p, t) = -p * u     # правая часть уравнения

u0    = 1.0             # начальное условие u(0) = 1
tspan = (0.0, 5.0)      # интервал по времени
p     = 0.5             # параметр

prob = ODEProblem(f1, u0, tspan, p)
sol  = solve(prob)

plot(sol)