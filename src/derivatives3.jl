using Plots
using ForwardDiff

fdst(x) = 2sin(x)+x^2

plot(fdst, 0, 5; label = "fdst(x)", xlabel = "x", lw = 2);
plot!(x -> ForwardDiff.derivative(fdst, x); label = "fdst'(x)", lw = 2, ls=:dash)

