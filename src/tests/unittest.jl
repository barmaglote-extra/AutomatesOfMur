using Test

function add(a, b)
    return a + b
end

@test isapprox(0.1 + 0.2, 0.3)
@test add(2, 3) == 5
@test add(2, 3) == 6
@test add(10, 20) == 30
@test add(-5, 5) == 0
