# Движение маятница по 2ому закону Ньютона

using DifferentialEquations
using Plots

function f(u, p, t)
    θ, ω = u
    dθ = ω
    dω = -(p.g / p.L) * sin(θ)
    return [dθ, dω]
end

u0    = [π/4, 0.0]        # θ(0) = 45°, ω(0) = 0 (отпустили без толчка)
tspan = (0.0, 10.0)
p     = (g = 9.81, L = 1.0)

prob = ODEProblem(f, u0, tspan, p)
sol  = solve(prob)

plot(sol, labels = ["θ" "ω"])