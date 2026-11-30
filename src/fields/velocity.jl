using Plots
using LinearAlgebra

# --------------------------------------------------
# 1. Источники и стоки
# --------------------------------------------------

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


sources = [
    (xs=7, ys=-4, Q=12),
    (xs=-15, ys=-6, Q=17),
    (xs=-10, ys=-14, Q=9),
    (xs=-7, ys=-14, Q=9),
    (xs=-15, ys=7, Q=4),
    (xs=-10, ys=8, Q=8),
    (xs=7, ys=-14, Q=13),
    (xs=2, ys=7, Q=13),
    (xs=17, ys=4, Q=-4),
    (xs=-5, ys=-4, Q=-6)
]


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
    Zilinder(-18, 3, 1.0),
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

            # Длина панели
            L = 2 * z.r * sin(π / N)

            push!(panels, (x=x, y=y, n=n, L=L))

        end
    end

    return panels
end


panels = make_panels(zilinders; N=60)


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

                dx = pi.x - pj.x
                dy = pi.y - pj.y

                r2 = dx^2 + dy^2

                # Влияние панели j на панель i
                A[i, j] = (
                    dot([dx, dy], pi.n) *
                    pj.L / (2π * r2)
                )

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

function cylinder_correction(x, y)

    v = [0.0, 0.0]

    for (p, qj) in zip(panels, q)

        dx = x - p.x
        dy = y - p.y

        r2 = dx^2 + dy^2

        if r2 < 1e-12
            continue
        end

        v += (qj * p.L / (2π * r2)) * [dx, dy]

    end

    return v
end


# --------------------------------------------------
# 6. Итоговое поле
# --------------------------------------------------

function field(x, y)

    # Не рассчитываем скорость внутри цилиндров
    if any(
        z -> (x-z.x)^2 + (y-z.y)^2 < z.r^2,
        zilinders
    )
        return [0.0, 0.0]
    end

    # Исходное поле + поправка
    v0 = field_of_vectors(x, y)

    vc = cylinder_correction(x, y)

    return v0 + vc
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
        if any(
            z -> (x-z.x)^2 + (y-z.y)^2 < z.r^2,
            zilinders
        )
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


display(p)