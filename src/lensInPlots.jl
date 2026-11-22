using Plots

x = 0:0.01:2π
y = sin.(x) .+ 0.05 .* sin.(30 .* x)   # синус с мелкой рябью

plot(x, y, label="сигнал", linewidth=1.5)
lens!([1.3, 1.9], [0.9, 1.1], inset=(1, bbox(0.55, 0.05, 0.4, 0.4)))