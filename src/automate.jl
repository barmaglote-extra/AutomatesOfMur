using Plots
@enum State S0 S1 S2

# Состояния
δ = Dict(
    (S0, 0) => S0,
    (S0, 1) => S1,
    (S1, 0) => S0,
    (S1, 1) => S2,
    (S2, 0) => S0,
    (S2, 1) => S2,
)

# Значения
λ = Dict(
    (S0, 0) => 0,
    (S0, 1) => 0,
    (S1, 0) => 0,
    (S1, 1) => 1,
    (S2, 0) => 0,
    (S2, 1) => 1,
)

function simulate(q0, inputs)
    q = q0
    for x in inputs
        out = λ[(q, x)]
        q = δ[(q, x)]
        println("вход ", x, " -> ", q, "   выход: ", out)
    end
    return q
end

classify(raw) = raw > 0 ? 1 : 0

println("Simulate: ")
simulate(S0, classify.([5, -2, 7, 0, 3]))


final_states = Set([S1, S2])

println("Check final state: ")
function accepts(q0, inputs)
    q = simulate(q0, inputs)
    return q in final_states
end

println(accepts(S0, classify.([5, 3, 2, 7, 0, -3, 2, -6])))


function reachable_states(q0, δ, alphabet)
    visited = Set([q0])
    queue = [q0]
    i = 1

    while i <= length(queue)
        q = queue[i]
        i += 1

        for x in alphabet
            next_q = δ[(q, x)]

            if !(next_q in visited)
                push!(visited, next_q)
                push!(queue, next_q)
            end
        end
    end

    return visited
end

reachable = reachable_states(S0, δ, [0, 1])

is_reachable(target, q0, δ, alphabet) = target in reachable_states(q0, δ, alphabet)

println("Is reachable ",  is_reachable(S2, S0, δ, [0, 1]))


function shortest_input(q0, target, δ, alphabet)
    visited = Set([q0])
    queue = [q0]
    predecessor = Dict{eltype(queue), Tuple{eltype(queue), eltype(alphabet)}}()
    i = 1

    while i <= length(queue)
        q = queue[i]
        i += 1

        if q == target
            break
        end

        for x in alphabet
            next_q = δ[(q, x)]

            if !(next_q in visited)
                push!(visited, next_q)
                predecessor[next_q] = (q, x)
                push!(queue, next_q)
            end
        end
    end

    if !(target in visited)
        return nothing
    end

    inputs = eltype(alphabet)[]
    q = target

    while q != q0
        prev_q, x = predecessor[q]
        push!(inputs, x)
        q = prev_q
    end

    reverse!(inputs)
    return inputs
end

println("Shortest input ", shortest_input(S0, S2, δ, [0, 1]))

function detect_cycle(q0, x, δ)
    seen = Dict{typeof(q0), Int}()
    q = q0
    step = 0

    while !haskey(seen, q)
        seen[q] = step
        q = δ[(q, x)]
        step += 1
    end

    cycle_start = seen[q]
    cycle_length = step - cycle_start

    return (
        repeated_state = q,
        cycle_start = cycle_start,
        cycle_length = cycle_length
    )
end

println("Detect cycle", detect_cycle(S0, 1, δ))
println("Detect cycle", detect_cycle(S0, 0, δ))

function has_cycle(states, δ, alphabet)
    indegree = Dict(q => 0 for q in states)

    for q in states, x in alphabet
        next_q = δ[(q, x)]
        indegree[next_q] += 1
    end

    queue = [q for q in states if indegree[q] == 0]
    i = 1
    removed = 0

    while i <= length(queue)
        q = queue[i]
        i += 1
        removed += 1

        for x in alphabet
            next_q = δ[(q, x)]
            indegree[next_q] -= 1

            if indegree[next_q] == 0
                push!(queue, next_q)
            end
        end
    end

    return removed < length(states)
end


println("Has cycle: ", has_cycle(instances(State), δ, [0, 1]))

function partition_by_outputs(states, λ, alphabet)
    groups = Dict{Vector{Int}, Vector{eltype(states)}}()
    for q in states
        signature = [λ[(q, x)] for x in alphabet]
        println(signature)
        push!(get!(groups, signature, eltype(states)[]), q)
    end
    println(groups)
    println(values(groups))
    return collect(values(groups))
end

println("partition_by_outputs")
println(partition_by_outputs(instances(State), λ, [0, 1]))

partition = partition_by_outputs(instances(State), λ, [0, 1])

group_of = Dict(q => i for (i, group) in enumerate(partition) for q in group)
println("group_of", group_of)

for q in instances(State)
    println(q, " (группа ", group_of[q], "): ", [group_of[δ[(q, x)]] for x in [0, 1]])
end


function equivalence_classes(states, δ, λ, alphabet)
    partition = partition_by_outputs(states, λ, alphabet)

    while true
        group_of = Dict(q => i for (i, group) in enumerate(partition) for q in group)

        groups = Dict{Tuple{Int, Vector{Int}}, Vector{eltype(states)}}()
        for q in states
            signature = (group_of[q], [group_of[δ[(q, x)]] for x in alphabet])
            push!(get!(groups, signature, eltype(states)[]), q)
        end
        new_partition = collect(values(groups))

        if length(new_partition) == length(partition)
            return new_partition
        end
        partition = new_partition
    end
end

println(equivalence_classes(instances(State), δ, λ, [0, 1]))

function reduce_automaton(states, δ, λ, alphabet)
    classes = equivalence_classes(states, δ, λ, alphabet)
    class_of = Dict(q => i for (i, class) in enumerate(classes) for q in class)

    δ̂ = Dict{Tuple{Int, Int}, Int}()
    λ̂ = Dict{Tuple{Int, Int}, Int}()
    for (i, class) in enumerate(classes)
        q = first(class)
        for x in alphabet
            δ̂[(i, x)] = class_of[δ[(q, x)]]
            λ̂[(i, x)] = λ[(q, x)]
        end
    end

    return classes, δ̂, λ̂
end

classes, δ̂, λ̂ = reduce_automaton(instances(State), δ, λ, [0, 1])
println(classes)
println(δ̂)
println(λ̂)