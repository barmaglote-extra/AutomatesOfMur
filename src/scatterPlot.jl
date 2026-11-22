using Plots

x = 0:0.2:2π
y = sin.(x)

scatter(x, y, label="точки", markersize=5, color=:red)

x = 0:0.2:2π
y_noisy = sin.(x) .+ 0.2 .* randn(length(x))

scatter(x, y_noisy, label="измерения")
plot!(x, sin.(x), label="теория", linewidth=2)


function ginger(x, y, a)
        x2 = 1.0 - y + a*abs(x)
        y2 = x
        x2, y2
end

x = [20.0]; y = [9.0]
for i in 1:4000
        x2,y2 = ginger(x[end], y[end], 1.76)
        push!(x, x2)
        push!(y, y2)
end

scatter(x, y; ms=0.5, legend=false, smooth=true)