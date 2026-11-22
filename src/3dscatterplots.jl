# using Pkg
# Pkg.add("PlotlyJS")  -- чтобы можно было вращать

using Plots
plotlyjs()

n = 200
X = randn(n)
Y = randn(n)
Z = randn(n)

scatter(X, Y, Z, label="облако", markersize=3, color=:blue, camera=(40, 30))
scatter(X, Y, Z, marker_z=Z, c=:viridis, markersize=4,
        markerstrokewidth=0, label=false, colorbar_title="z",
        camera=(40, 30))


t = range(0, 4π, length=300)
X = cos.(t) .+ 0.1 .* randn(length(t))
Y = sin.(t) .+ 0.1 .* randn(length(t))
Z = t .+ 0.1 .* randn(length(t))

scatter(X, Y, Z, marker_z=t, c=:turbo, markersize=3,
        markerstrokewidth=0, label=false)