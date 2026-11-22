using Plots

f(x, y) = x^2 + y^2          # чаша
gx(x, y) = 2x                # производная по x
gy(x, y) = 2y                # производная по y

pts = [(x, y) for x in -2:0.4:2 for y in -2:0.4:2]
X = first.(pts)
Y = last.(pts)

U = gx.(X, Y)
V = gy.(X, Y)

quiver(X, Y, quiver=(0.1 .* U, 0.1 .* V), aspect_ratio=:equal, legend=false)