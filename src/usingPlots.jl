using Plots


# x = -π:π/1000:π
# f1(x) = sin(1/x)
# f2(x) = sin(x)+cos(x)
f(x) = sin(1/x)*exp(x)

# result1 = plot([f1, f2], -π, π)


# x = 0:5π/1000:5π
# result2 = plot([x; 5π .+ x], [sin.(x); -exp.(-x .* 0.2) .* sin.(x)])

# plot(result1, result2)


# plot(sin, -π, π)
# plot!(cos)
# plot!(f)


parabola = plot(x -> x^2)
ps = plot(sin, 0, 2π)
plot!(ps, cos)

plot(ps, plot(f), plot(s -> s^3), parabola, label="sin(x)", linewidth=2, color=:red, linestyle=:dash)
xlabel!("x")
title!("Синус и косинус")


plot(x, sin.(x), label="sin(x)", linewidth=2, color=:blue)
plot!(x, cos.(x), label="cos(x)", linewidth=2, color=:red, linestyle=:dash)
xlabel!("x")
ylabel!("y")
title!("Синус и косинус")

plot(r -> r*sin(r), r -> r*cos(r), 0, 8π, label="окружность", linewidth=2, aspect_ratio=:equal)


t = 0:0.01:2π
k = 5
r = cos.(k .* t)

plot(r .* cos.(t), r .* sin.(t), label="роза k=$k", linewidth=2, aspect_ratio=:equal)

# Polar

plot(0:2π/500:2π, t -> 1 + 0.2*sin(8t), proj=:polar)


# 3D

t = 0:0.05:6π

plot(cos.(t), sin.(t), t, label="спираль", linewidth=2)

plot(cos.(t), sin.(t), t, label="спираль", linewidth=2, camera=(30, 60))

# Many ploats at one

x = 0:0.05:2π

p1 = plot(x, sin.(x), title="sin", legend=false)
p2 = plot(x, cos.(x), title="cos", legend=false)
p3 = scatter(x, sin.(x) .+ 0.2 .* randn(length(x)), title="шум", legend=false, smooth=true)
p4 = plot(x, sin.(x) .* cos.(x), title="sin·cos", legend=false)

plot(p1, p2, p3, p4, layout=(2, 2), size=(800, 600))