using Plots

factorial(4)
factorial(8)
factorial(12)

plot([0:1:10], x -> log(factorial(x)))