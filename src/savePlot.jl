using Plots

x = 0:0.05:2π
p = plot(x, sin.(x), label="sin(x)", linewidth=2)

savefig(p, "sinus.png")