using Plots
multiplication_generator = [x * y for x in 1:10, y in 1:10]
println("Original:")
display(multiplication_generator)

result = [
    n for n in multiplication_generator
    if n % 2 == 0 && n % 7 == 0
] |> unique

println("Filtered:")
display(result)
plot(1:1:10, [multiplication_generator[2, :] multiplication_generator[5, :]])