using Plots

f(x, y) = x^2 + 2y^2 + x*y
gx(x, y) = 2x + y
gy(x, y) = 4y + x

xs = -2:0.05:2
ys = -2:0.05:2

contour(xs, ys, f, levels=10, c=:viridis, aspect_ratio=:equal, colorbar=false)

pts = [(x, y) for x in -2:0.4:2 for y in -2:0.4:2]
X = first.(pts)
Y = last.(pts)

U = gx.(X, Y)
V = gy.(X, Y)

quiver!(X, Y, quiver=(0.05 .* U, 0.05 .* V), color=:black)