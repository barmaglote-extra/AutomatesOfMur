using Turing, StatsPlots

@model function coin(Nheads, L)
    Pheads ~ Uniform(0, 1)
    Nheads ~ Binomial(L, Pheads)
end

# Исходные данные
Nheads = 7
L = 10

# Создаём модель
model = coin(Nheads, L)

# Получаем выборку
chain = sample(model, MH(), 10000)

# Показываем результаты
display(chain)

# Строим гистограмму
histogram(chain[:Pheads],
    xlabel = "Probability of heads",
    ylabel = "Frequency",
    label = "Posterior distribution")