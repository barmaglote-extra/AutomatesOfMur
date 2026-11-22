using Plots
f(x, y) = [-x, -y]

function fnorm(x, y)
    l = hypot(x, y)
    if l == 0
        return [0, 0]
    end
    f(x, y)./l
end

println(fnorm(3,4))
println(fnorm(0,0))
println(fnorm(1,0))
println(fnorm(10,0))

pts = [(x, y) for x in -5:1:5 for y in -5:1:5]
println(typeof(pts))

X = first.(pts)
Y = last.(pts)

U = [fnorm(x, y)[1] for (x, y) in pts]
V = [fnorm(x, y)[2] for (x, y) in pts]

quiver(X, Y, quiver=(U, V), aspect_ratio=:equal, legend=false)