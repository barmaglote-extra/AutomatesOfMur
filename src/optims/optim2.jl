using Optim
using Plots

f(x) = (x[1] - 4)^2 + (x[2] - 2)^2

# result = optimize(f, [0.0, 0.0])
options = Optim.Options(store_trace = true, extended_trace = true)
result = optimize(f, [0.0, 0.0], options)

println("Решение: ", Optim.minimizer(result))
println("Минимум: ", Optim.minimum(result))

ite = getfield.(result.trace, :iteration)
val = getfield.(result.trace, :value)

# зависимость функции потерь от шага оптимизации
display(plot(ite, val; xlabel = "Итерация", ylabel = "Значение функции"))