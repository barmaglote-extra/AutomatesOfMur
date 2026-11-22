using Plots

numbers = [1, 2, 3, 4, 5]
println(foldl(+, numbers))
println(foldr(+, numbers))
println(foldl(+, numbers; init=100))

println(foldl(-, [10, 5, 2]))
println(foldr(-, [10, 5, 2]))


function find_maxima(f, a, b; step=0.01)

    # Создаём сетку
    x = a:step:b

    # Вычисляем значения функции
    y = f.(x)

    # Ищем индексы локальных максимумов
    inds = findall(
        i -> y[i] >= y[i-1] && y[i] >= y[i+1],
        2:length(y)-1
    )

    # Возвращаем координаты максимумов
    return (x=x[inds], y=y[inds])
end


f(x) = sin(x) + 2x * cos(x)

result = find_maxima(f, 0, 6π)

plot(0:0.01:6π, f.(0:0.01:6π), label="sin(x)")

scatter!(result.x, result.y,
    markersize=8,
    color=:red,
    label="Maxima"
)

map([1, 2, 3, 4]) do x
    x^2
end

function experiment()
    a = 5

    result = map([1, 2, 3]) do x
        a + x
    end

    return result
end

println(experiment())


eval(:(3 * 5))

operation = :*

f1 = getfield(Base, operation)

expr = Expr(:call, operation, 6, 7)

println(eval(expr))
println(f1)
println(f1(6,7))

mkvar(s, v) = eval(:($(Symbol(s)) = $v))
mkvar("Arthur", 45)
Arthur