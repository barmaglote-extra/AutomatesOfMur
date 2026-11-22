using Plots

pts = [(x, y) for x in -2:0.4:2 for y in -2:0.4:2]
X = first.(pts)
Y = last.(pts)

U = -Y
V = X

quiver(X, Y, quiver=(0.2 .* U, 0.2 .* V), aspect_ratio=:equal, legend=false)