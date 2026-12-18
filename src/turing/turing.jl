using Turing, StatsPlots

@model function coin(Nheads, L)
    Pheads ~ Uniform(0, 1)
    Nheads ~ Binomial(L, Pheads)
end

# Исходные данные
Nheads = 7
L = 10

# Создание модели
model = coin(Nheads, L)

# MCMC-сэмплирование
chain = sample(model, NUTS(), 1000)

# Вывод результатов
display(chain)

# Построение графика
histogram(chain[:Pheads],
    xlabel = "Probability of heads",
    ylabel = "Frequency",
    label = "Posterior distribution")