using Plots

x = -3:0.1:3
y = -3:0.1:3

f(x, y) = sin(x) * cos(y)
f(x, y) = x^2 + y^2
f(x, y) = sin(sqrt(x^2 + y^2))

surface(x, y, f)
#wireframe(x, y, f)   # каркас
#contour(x, y, f)     # линии уровня, вид сверху
#heatmap(x, y, f)     # цветовая карта


surface(x, y, f, c=:viridis, camera=(40, 50), colorbar_title="z")
surface(x, y, f, c=cgrad([:blue, :white, :red]), clims=(-1, 1))

f(x, y) = sin(x) * cos(y) + 0.3 * x

contour(x, y, f, levels=15, c=:viridis, linewidth=1.5, colorbar_title="z")
contour(x, y, f, levels=10, contour_labels=true, c=:turbo)
contour(x, y, f, levels=15, fill=true, c=:viridis)
surface(x, y, f, c=:viridis, camera=(40, 50))
contour!(x, y, f, levels=15, c=:viridis, linewidth=1, fill=false)


p1 = surface(x, y, f, c=:viridis, camera=(40, 50))
p2 = contour(x, y, f, levels=15, c=:viridis)
plot(p1, p2, layout=(1, 2), size=(900, 400))

heatmap(x, y, f, c=:viridis, aspect_ratio=:equal)
contour!(x, y, f, levels=10, color=:white, linewidth=1, colorbar=false)