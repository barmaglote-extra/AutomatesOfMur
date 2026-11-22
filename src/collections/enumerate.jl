l1 = collect(enumerate([10 20; 30 40; 50 60]))
l2 = collect(enumerate([10 20 30]))
l3 = collect(enumerate([10; 20; 30]))
println(l1)
println(l2)
println(l3)
println(typeof(l1))
println(typeof(l2))
println(typeof(l3))


for i in enumerate([10 20; 30 40; 50 60])
    println(i)
end

for i in enumerate([10 20 30])
    println(i)
end

for i in enumerate([10; 20; 30])
    println(i)
end