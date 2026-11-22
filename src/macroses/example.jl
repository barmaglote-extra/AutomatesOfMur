@show 2 + 3

@time sin(1.5)

@time cos(2.5)

@time exp(3.0)


macro mkvarmacro(s, v)
    ss = Symbol(s)
    return esc(:($ss = $v))
end

@mkvarmacro("color", 17)
color
