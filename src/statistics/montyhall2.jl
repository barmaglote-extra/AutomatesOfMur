using Plots

function monty_hall(switch::Bool)
    car  = rand(1:3)
    pick = rand(1:3)

    opened = rand(setdiff(1:3, (pick, car)))

    if switch
        pick = only(setdiff(1:3, (pick, opened)))
    end

    return pick == car
end

n = 10_000
stay_wins = [monty_hall(false) for _ in 1:n]
swap_wins = [monty_hall(true)  for _ in 1:n]

# доля выигрышей после каждой сыгранной игры
stay_freq = cumsum(stay_wins) ./ (1:n)
swap_freq = cumsum(swap_wins) ./ (1:n)

plot(stay_freq, label="Без смены", xlabel="Число игр", ylabel="Доля выигрышей", ylims=(0, 1))
plot!(swap_freq, label="Со сменой")
hline!([1/3, 2/3], linestyle=:dash, color=:gray, label="1/3 и 2/3")