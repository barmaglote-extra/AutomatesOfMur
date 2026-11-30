# Движение маятница по 2ому закону Ньютона с учетом тренваия.
# θ'' = -(g/L) · sin θ - b · ω

using DifferentialEquations
using Measurements
using Plots

function f_damped(u, p, t)
    θ, ω = u
    dθ = ω
    dω = -(p.g / p.L) * sin(θ) - p.b * ω
    return [dθ, dω]
end

u0    = [π/4 ± 0.02, 0.0 ± 0.0]
tspan = (0.0, 20.0)
p     = (g = 9.81, L = 1.0 ± 0.02, b = 0.3)

prob = ODEProblem(f_damped, u0, tspan, p)
sol  = solve(prob)

plot(sol, labels = ["θ" "ω"])

θ = [u[1] for u in sol.u]

plot!(sol.t, Measurements.value.(θ),
     ribbon = Measurements.uncertainty.(θ),
     label = "θ", xlabel = "t")