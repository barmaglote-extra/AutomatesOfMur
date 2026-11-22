using LinearAlgebra

struct Point
    x::Int
    y::Int
end

p = Point(10, 20)

println(p.x)

# p.x = 100 # ERROR: setfield!: immutable struct of type Point cannot be changed


mutable struct Person
    name::String
    age::Int
end

person = Person("Alex", 25)

person.age = 26

println(person.age)

function change_array!(arr)
    arr[1] = 999
end

numbers = [10, 20, 30]

change_array!(numbers)

println(numbers)

function change_number!(x)
    x = 999
end

number = 10

change_number!(number)

println(number)



a = [1, 2, 3]
b = [4, 5, 6]

println(dot(a, b))
println(a .* b)
