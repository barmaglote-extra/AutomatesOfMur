
using JuMP
using HiGHS

# Создаём модель оптимизации
model = Model(HiGHS.Optimizer)

# Выбираем симплекс-метод
set_optimizer_attribute(model, "solver", "simplex")

# Переменные: количество продукции
@variable(model, xA >= 0)
@variable(model, xB >= 0)

# Целевая функция: максимизация прибыли
@objective(model, Max, 3*xA + 5*xB)

# Ограничения по ресурсам
@constraint(model, 2*xA + xB <= 10)
@constraint(model, xA + 2*xB <= 8)

# Запускаем оптимизацию
optimize!(model)

# Выводим результаты
println("Статус: ", termination_status(model))

if is_solved_and_feasible(model)
    println("Продукт A: ", value(xA))
    println("Продукт B: ", value(xB))
    println("Максимальная прибыль: ", objective_value(model))

    println("Использовано ресурса 1: ",
        2*value(xA) + value(xB))

    println("Использовано ресурса 2: ",
        value(xA) + 2*value(xB))
end
