using Flux

xs = Float32.(0:5)'                              # вход: матрица 1×6
ys = Float32.([1.1 2.9 5.2 7.1 8.8 11.2])        # ответы: матрица 1×6

model = Dense(1 => 1)                            # один слой: y = w·x + b

loss(m, x, y) = Flux.mse(m(x), y)                # средний квадрат ошибки

opt_state = Flux.setup(Adam(0.05), model)        # оптимизатор

for epoch in 1:2000
    grads = Flux.gradient(m -> loss(m, xs, ys), model)
    Flux.update!(opt_state, model, grads[1])
end

model(Float32[6;;])    # предсказание в точке x = 6