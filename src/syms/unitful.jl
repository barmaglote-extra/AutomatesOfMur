using Unitful
u"1m" + u"1cm"
u"1.0m" + u"1cm"
u"1.0m/1s"

m = u"m"

1m + u"1km"

km = u"km"

5m+2km

g = "9.8m/s^2";
uparse(g)

s = u"s"
minute = u"minute"
2s+ 1minute

# конвертация
v = 10u"m/s"
uconvert(u"km/hr", v)
ustrip(v)
typeof(minute)
typeof(1minute)

convert(Float64, u"1m/100cm")

u"1m * 1m"

u"1m" * u"1m"

1u"m" * 1u"m"

ustrip(1u"m" * 1u"m")

unit(1u"m" * 1u"m")