# julia -t 4
Threads.nthreads()

# single thread

n = 1_000_000

result = zeros(n)

for i in 1:n
    result[i] = i^2
end

# multithreads


n = 1_000_000

result = zeros(n)

Threads.@threads for i in 1:n
    result[i] = i^2
end

# Неправильный подход, будет race conditions

total = 0

Threads.@threads for i in 1:1000
    total += i
end

println(total)

# Правильный подход хранить отдельную переменную для каждого потока

n = 1000

partial = zeros(Int, Threads.maxthreadid())
println(Threads.maxthreadid())

Threads.@threads for i in 1:n
    partial[Threads.threadid()] += i
end
println(partial)
total = sum(partial)

println(total)

# Отдельные потоки

function task1()
    sleep(2)
    println("Первая задача")
end

function task2()
    sleep(2)
    println("Вторая задача")
end

t1 = Threads.@spawn task1()
t2 = Threads.@spawn task2()

fetch(t1)
fetch(t2)