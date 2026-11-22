using Plots

f(x, y) = x^2 + 2y^2 + x*y
gx(x, y) = 2x + y
gy(x, y) = 4y + x

# градиентный спуск
function descend(x0, y0; lr=0.1, steps=30)
    xs = [x0]
    ys = [y0]
    x, y = x0, y0
    for _ in 1:steps
        x, y = x - lr * gx(x, y), y - lr * gy(x, y)
        push!(xs, x)
        push!(ys, y)
    end
    return xs, ys
end

px, py = descend(1.8, 1.5)

# рисуем
gx_range = -2:0.05:2
gy_range = -2:0.05:2

contour(gx_range, gy_range, f, levels=15, c=:viridis,
        aspect_ratio=:equal, colorbar=false)
plot!(px, py, color=:red, linewidth=2, marker=:circle, markersize=3, label="путь")