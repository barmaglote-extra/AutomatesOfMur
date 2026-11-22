using Test

function add(a, b)
    a + b
end

function multiply(a, b)
    a * b
end

@testset "Арифметические функции" begin

    @test add(2, 3) == 5
    @test add(-2, 2) == 0

    @test multiply(2, 3) == 6
    @test multiply(5, 5) == 25

end