function monty_hall(switch::Bool)
    car  = rand(1:3)
    pick = rand(1:3)

    # ведущий открывает дверь, которая не выбрана и не с машиной
    opened = rand(setdiff(1:3, (pick, car)))

    if switch
        pick = only(setdiff(1:3, (pick, opened)))
    end

    return pick == car
end

n = 1_000_000
stay = count(_ -> monty_hall(false), 1:n) / n
swap = count(_ -> monty_hall(true),  1:n) / n

println("Без смены: ", stay)   # ≈ 0.333
println("Со сменой: ", swap)   # ≈ 0.667