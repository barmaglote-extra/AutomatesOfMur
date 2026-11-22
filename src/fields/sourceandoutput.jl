using Plots

function source(x, y; xs, ys, Q)
    r = (x - xs)^2 + (y - ys)^2
    if r == 0
        return [0, 0]
    end
    (Q/(2π)/r)*[x - xs, y - ys]
end

pts = [(x, y) for x in -10:0.5:10 for y in -10:0.5:10]

X = first.(pts)
Y = last.(pts)

sources = [
    (x, y) -> source(x, y; xs=7, ys=-4, Q=9),
    (x, y) -> source(x, y; xs=-7, ys=6, Q=-18),
    (x, y) -> source(x, y; xs=-1, ys=1, Q=4),
    (x, y) -> source(x, y; xs=6, ys=3, Q=-3),
    (x, y) -> source(x, y; xs=-4, ys=-3, Q=-3)
]

field(x, y) = reduce(+, [s(x, y) for s in sources])

U = [field(x, y)[1] for (x, y) in pts]
V = [field(x, y)[2] for (x, y) in pts]

function streamline(x, y; h=0.05, steps=1000)

    xs = [x]
    ys = [y]

    for i in 1:steps

        v = field(x, y)

        speed = hypot(v[1], v[2])

        if speed < 1e-10
            break
        end

        # Нормируем направление
        dx = v[1] / speed
        dy = v[2] / speed

        # Делаем шаг
        x += h * dx
        y += h * dy

        push!(xs, x)
        push!(ys, y)

        # Не выходим за пределы области
        if abs(x) > 10 || abs(y) > 10
            break
        end
    end

    return xs, ys
end

p = quiver(
    X, Y,
    quiver=(U, V),
    aspect_ratio=:equal,
    legend=false
)

seeds = [( -10.0, y) for y in -10:0.5:10]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=1.5)
end

seeds = [( 10.0, y) for y in -10:0.5:10]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=1.5)
end

seeds = [( x, -10.0) for x in -10:0.5:10]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=1.5)
end

display(p)