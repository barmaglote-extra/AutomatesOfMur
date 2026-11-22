# Test — автоматические тесты.
# Debugger.jl — пошаговая отладка.
# Infiltrator.jl — интерактивные точки останова.
# @assert — проверка условий непосредственно в программе.
# @code_warntype — исследование вывода типов компилятором.

using Test
using MyProject

@testset "MyProject tests" begin

    @test add(2, 3) == 5
    @test add(-2, 2) == 0

    @test multiply(2, 3) == 6
    @test multiply(4, 5) == 20

end