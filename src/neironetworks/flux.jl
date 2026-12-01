using Flux
using Plots

Xs = Float32.(0:0.1:10)
Ys = Float32.(2Xs .+ 2(rand(length(Xs)).-0.5))

# plot(Xs, Ys)

model = Dense( 1 => 1)

loss(model, x, y) = Flux.mse(model(x), y)
opt_state = Flux.setup(Flux.Adam(0.1), model)

data = [(Xs', Ys')]

for i in 1:1000
    Flux.train!(loss, model, data, opt_state)
end

X_прогноз = [[x] for x in Xs]
Y_прогноз = model.(X_прогноз)

plot( Xs, Ys, label="Исходная выборка", legend=:topleft, lw = 2)
plot!( Xs, vec(hcat(X_прогноз...)), label="Прогноз", lw = 2)