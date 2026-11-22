using Plots

p1 = plot(sin, cos, 0, 2pi; title="A Cirle", ratio=1, grid=false, ticks=false, legend=false)
p2 = plot(x -> x^2, -1, 1; title="A Parabola", gridalpha=0.4, gridstyle=:dot, legend=false)
p3 = plot(r -> r*cos.(1/r); proj=:polar)
plot(p1, p2, p3; plot_title="Two Shapes", plot_titlefontsize=20)

