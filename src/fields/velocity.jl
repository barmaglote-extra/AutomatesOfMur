using Plots

function source(x, y; xs, ys, Q)
    r = (x - xs)^2 + (y - ys)^2
    if r == 0
        return [0, 0]
    end
    (Q/(2π)/r)*[x - xs, y - ys]
end

pts = [(x, y) for x in -20:1.0:20 for y in -15:1.0:12]

X = first.(pts)
Y = last.(pts)

sources = [
    (xs=7, ys=-4, Q=12),
    (xs=-7, ys=6, Q=-16),
    (xs=-15, ys=-6, Q=17),
    (xs=2, ys=7, Q=13),
    (xs=6, ys=3, Q=-14),
    (xs=-4, ys=-3, Q=-17)
]


field(x, y) = reduce(+, [source(x, y; s...) for s in sources])

U = [field(x, y)[1] for (x, y) in pts]
V = [field(x, y)[2] for (x, y) in pts]

function streamline(x, y; dt=0.01, steps=10000)

    xs = [x]
    ys = [y]

    for i in 1:steps

        v = field(x, y)

        speed = hypot(v[1], v[2])

        if speed < 1e-10
            break
        end

        x += v[1]*dt
        y += v[2]*dt

        # Не выходим за пределы области
        if abs(x) > 20 || abs(y) > 15
            break
        end

        # попали внутрь одного из стоков
        if any(s -> s.Q < 0 && hypot(x - s.xs, y - s.ys) < 0.2, sources)
            break
        end

        push!(xs, x)
        push!(ys, y)
    end

    return xs, ys
end

p = quiver(
    X, Y,
    quiver=(U, V),
    aspect_ratio=:equal,
    legend=false,
    linewidth=0.5,
    size=(1200, 800)
)

seeds = [( -20.0, y) for y in -12:2.0:12]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=2.5)
end

seeds = [( 20.0, y) for y in -12:2.0:12]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=2.5)
end

seeds = [( x, -14.0) for x in -20:2.0:20]

for (x0, y0) in seeds
    xs, ys = streamline(x0, y0)
    plot!(p, xs, ys, linewidth=2.5)
end

# for x in [-6.9, -6.99, -6.999]
#     v1 = source(x, 6.0; xs=-7, ys=6, Q=-18)
#     println("x = $x, v = $v1, speed = $(hypot(v1...))")
# end

display(p)