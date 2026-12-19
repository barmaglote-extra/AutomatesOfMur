using Plots
using LinearAlgebra

# --------------------------------------------------
# 0. Интегрирование методом трапеций
# --------------------------------------------------

function trapezoidal(f, a, b, N)
    h = (b - a) / N
    s = (f(a) + f(b)) / 2

    for i in 1:N-1
        s += f(a + i*h)
    end

    return h * s
end

# --------------------------------------------------
# 1. Источники и стоки
# --------------------------------------------------

# --------------------------------------------------
# Аналитическая скорость от панели источников
# --------------------------------------------------

# Касательная к панели компонента (вдоль ξ)
function source_panel_vx_analytic(σ, ξ, η, L)
    num = (ξ + L/2)^2 + η^2
    den = (ξ - L/2)^2 + η^2
    # на концах панели логарифм уходит в бесконечность
    if num == 0 || den == 0
        return 0.0
    end
    return σ / (4π) * log(num / den)
end

# Нормальная к панели компонента (вдоль η)
function source_panel_vy_analytic(σ, ξ, η, L)
    # То же самое, что arctan((ξ+L/2)/η) - arctan((ξ-L/2)/η),
    # но без деления на η: это угол, под которым панель видна из точки

    θ = atan(η, ξ - L/2) - atan(η, ξ + L/2)
    return σ / (2π) * θ
end

function panel_velocity(p, x, y; σ=1.0)
    rx = x - p.x
    ry = y - p.y

    # Локальные координаты точки относительно центра панели
    ξ = rx * p.t[1] + ry * p.t[2]
    η = rx * p.n[1] + ry * p.n[2]

    uξ = source_panel_vx_analytic(σ, ξ, η, p.L)
    uη = source_panel_vy_analytic(σ, ξ, η, p.L)

    # Обратно в глобальные координаты
    return uξ .* p.t .+ uη .* p.n
end

function source(x, y; xs, ys, Q)
    r2 = (x - xs)^2 + (y - ys)^2

    if r2 == 0
        return [0.0, 0.0]
    end

    (Q / (2π * r2)) * [x - xs, y - ys]
end

function source_left2right(x, y; xs, Q)
    dx = x - xs

    if dx == 0
        return [0.0, 0.0]
    end

    (Q / (2π * dx^2)) * [dx, 0.0]
end

source_panel_vx(σ, η, ξ, s) = σ * (ξ - s) / (2π * ((ξ - s)^2 + η^2))
source_panel_vy(σ, η, ξ, s) = σ * η       / (2π * ((ξ - s)^2 + η^2))

# function panel_velocity(p, x, y; σ=1.0, Nint=20)
#     rx = x - p.x
#     ry = y - p.y

#     # Локальные координаты точки относительно центра панели
#     ξ = rx * p.t[1] + ry * p.t[2]
#     η = rx * p.n[1] + ry * p.n[2]

#     a, b = -p.L/2, p.L/2

#     uξ = trapezoidal(s -> source_panel_vx(σ, η, ξ, s), a, b, Nint)
#     uη = trapezoidal(s -> source_panel_vy(σ, η, ξ, s), a, b, Nint)

#     # Обратно в глобальные координаты
#     return uξ .* p.t .+ uη .* p.n
# end

sources = [(xs=2, ys=7, Q=13)]
# sources = [
#     (xs=7, ys=-4, Q=12),
#     (xs=-15, ys=-6, Q=17),
#     (xs=-10, ys=-14, Q=9),
#     (xs=-7, ys=-14, Q=9),
#     (xs=-15, ys=7, Q=4),
#     (xs=-10, ys=8, Q=8),
#     (xs=7, ys=-14, Q=13),
#     (xs=2, ys=7, Q=13),
#     (xs=17, ys=4, Q=-4),
#     (xs=-5, ys=-4, Q=-6)
# ]


function field_of_vectors(x, y)
    v = reduce(+, [source(x, y; s...) for s in sources])

    v += source_left2right(
        x, y;
        xs=-21,
        Q=50
    )

    return v
end


# --------------------------------------------------
# 2. Цилиндры
# --------------------------------------------------

struct Zilinder
    x::Float64
    y::Float64
    r::Float64
end


zilinders = [
    Zilinder(-15, 3, 1.0),
    Zilinder(0, 0, 2.5),
    Zilinder(12, 4, 1.5)
]


# --------------------------------------------------
# 3. Разбиваем цилиндры на панели
# --------------------------------------------------

function make_panels(zilinders; N=40)

    panels = []

    for z in zilinders

        θ = range(0, 2π; length=N+1)

        for i in 1:N

            θ1 = θ[i]
            θ2 = θ[i+1]

            θm = (θ1 + θ2) / 2

            # Центр панели
            x = z.x + z.r * cos(θm)
            y = z.y + z.r * sin(θm)

            # Единичная нормаль наружу
            n = [cos(θm), sin(θm)]
            t = [-sin(θm), cos(θm)]

            # Длина панели
            L = 2 * z.r * sin(π / N)

            push!(panels, (x=x, y=y, n=n, t=t, L=L))

        end
    end

    return panels
end

function make_panels(vertices::AbstractVector{<:NamedTuple})
    panels = []

    for i in eachindex(vertices)
        j = i == lastindex(vertices) ? firstindex(vertices) : nextind(vertices, i)

        dx = vertices[j].x - vertices[i].x
        dy = vertices[j].y - vertices[i].y

        mx = vertices[i].x + dx / 2
        my = vertices[i].y + dy / 2

        L = hypot(dx, dy)
        n = [dy / L, -dx / L]
        t = [dx / L, dy / L]

        push!(panels, (x=mx, y=my, n=n, t=t, L=L))
    end

    return panels
end

panels = make_panels(zilinders; N=60)

# vertices = [
#     (x=-9.0, y=2.0),
#     (x=-7.0, y=2.0),
#     (x=-7.0, y=4.0),
#     (x=-9.0, y=4.0)
# ]

vertices = [
    (x=-10.0, y=3.0),
    (x=-7.0, y=2.0),
    (x=-6.0,  y=3.5),
    (x=-2.0,  y=6.0),
    (x=-4.0,  y=8.0),
    (x=-6.0, y=7.0)
]

append!(panels, make_panels(vertices))

# --------------------------------------------------
# 4. Рассчитываем интенсивности панелей
# --------------------------------------------------

function calculate_strengths(panels)

    N = length(panels)

    A = zeros(N, N)
    b = zeros(N)

    for i in 1:N

        pi = panels[i]

        # Исходная скорость в центре панели
        v0 = field_of_vectors(pi.x, pi.y)

        # Правая часть уравнения
        b[i] = -dot(v0, pi.n)

        for j in 1:N

            pj = panels[j]

            if i == j

                # Собственное влияние панели
                A[i, j] = 0.5

            else
                A[i, j] = dot(panel_velocity(pj, pi.x, pi.y), pi.n)

            end
        end
    end

    # Решаем систему линейных уравнений
    q = A \ b

    return q
end


q = calculate_strengths(panels)


# --------------------------------------------------
# 5. Рассчитываем поправку от цилиндров
# --------------------------------------------------

function panel_correction(x, y)
    v = [0.0, 0.0]
    for (p, qj) in zip(panels, q)
        # пропускаем точку, лежащую прямо на панели
        rx, ry = x - p.x, y - p.y
        if abs(rx*p.n[1] + ry*p.n[2]) < 1e-9 &&
           abs(rx*p.t[1] + ry*p.t[2]) <= p.L/2
            continue
        end
        v += qj * panel_velocity(p, x, y)
    end
    return v
end


# --------------------------------------------------
# 6. Итоговое поле
# --------------------------------------------------

function field(x, y)

    # Не рассчитываем скорость внутри цилиндров


    if inside_obstacle(x, y)
        return [0.0, 0.0]
    end

    # Исходное поле + поправка
    v0 = field_of_vectors(x, y)

    vc = panel_correction(x, y)

    return v0 + vc
end

function inside_obstacle(x, y)
    inside_cylinder(x, y) || inside_polygon(x, y)
end

function inside_cylinder(x, y)
    return any(z -> (x-z.x)^2 + (y-z.y)^2 < z.r^2, zilinders)
end

function inside_polygon(x, y)

    inside = false

    j = length(vertices)

    for i in eachindex(vertices)

        xi, yi = vertices[i].x, vertices[i].y
        xj, yj = vertices[j].x, vertices[j].y

        if (yi > y) != (yj > y)

            xc = xi + (y-yi) * (xj-xi) / (yj-yi)

            if x < xc
                inside = !inside
            end

        end

        j = i
    end

    return inside
end


# --------------------------------------------------
# 7. Сетка для визуализации
# --------------------------------------------------

pts = [
    (x, y)
    for x in -20:1.0:20
    for y in -15:1.0:12
]

X = first.(pts)
Y = last.(pts)

U = [field(x, y)[1] for (x, y) in pts]
V = [field(x, y)[2] for (x, y) in pts]


# --------------------------------------------------
# 8. Линии тока
# --------------------------------------------------

function streamline(x, y; dt=0.01, steps=10000)

    xs = [x]
    ys = [y]

    for i in 1:steps

        v = field(x, y)

        speed = hypot(v...)

        if speed < 1e-10
            break
        end

        x += v[1] * dt
        y += v[2] * dt

        if abs(x) > 20 || abs(y) > 15
            break
        end

        # Попали внутрь стока
        if any(
            s -> s.Q < 0 &&
            hypot(x-s.xs, y-s.ys) < 0.2,
            sources
        )
            break
        end

        # Не продолжаем интегрирование внутри цилиндра
        if inside_obstacle(x, y)
            break
        end

        push!(xs, x)
        push!(ys, y)

    end

    return xs, ys
end


# --------------------------------------------------
# 9. Рисуем векторное поле
# --------------------------------------------------

p = quiver(
    X, Y,
    quiver=(U, V),
    aspect_ratio=:equal,
    legend=false,
    linewidth=0.5,
    size=(1200, 800)
)


seeds = [( -20.0, y) for y in -15:1.0:12]

for (x0, y0) in seeds

    xs, ys = streamline(x0, y0)

    plot!(p, xs, ys, linewidth=2.5)

end


# --------------------------------------------------
# 10. Рисуем цилиндры
# --------------------------------------------------

function circle(z::Zilinder; n=100)

    θ = range(0, 2π; length=n)

    Shape(
        z.x .+ z.r .* cos.(θ),
        z.y .+ z.r .* sin.(θ)
    )
end

for z in zilinders
    plot!(p, circle(z), fillcolor=:silver)
end

rectangle = Shape(
    [v.x for v in vertices],
    [v.y for v in vertices]
)

plot!(p, rectangle, fillcolor=:orange, fillalpha=0.3)

display(p)


