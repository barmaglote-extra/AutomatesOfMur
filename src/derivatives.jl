using Plots
using ForwardDiff
ForwardDiff.derivative(sin, 0.0)

fdst(x) = (x - floor(x))^2 / ceil(x)

plot(fdst, 0, 5; label = "fdst(x)", xlabel = "x", lw = 2);
plot!(x -> ForwardDiff.derivative(fdst, x); label = "fdst'(x)", lw = 2, ls=:dash)

