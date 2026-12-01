using Plots
   using Printf
   using JLD
   worldgrad = cgrad([:blue, :red, :black, :green], [0.25, 0.50, 0.75],
               categorical=true)
   n = 16
   initial = Dict("infected"=>0.5, "isolated"=>0.15)
   transition = Dict("infected"=>0.05, "dead"=>0.1, "dud"=>7)
   include("plotworld.jl")
   """Simulate pandemic growth.
       n: length of side of world array;
       initial: starting proportions of infected and isolated subpopulations;
       transition: probabilities of infection and of death after dud days of
                   infection;
       days: number of days before stopping;
       seeding: selects spatially random or centered initial distribution of
                infected individuals;
       plotmode: display or save plots of simulation while running, or save
                 only the final state.
   """
   function pandemic(n::Int, initial, transition, days::Int; seeding=:normal,
                     plotmode=:display)
       noi = [] # Number of infected people
       nod = [] # Number of dead people
       function finish()
           if plotmode == :last
               plotfilename = @sprintf "%d.png" days
               savefig(plotworld(world, noi, nod, worldgrad), plotfilename);
           end
           @save "pandata.jld" world noi nod
       end
       function nif(I, J) # Number of infected neighbors of an uninfected cell
           return sum(world[I-1:I+1,J-1:J+1] .== infected)
       end
       tpi = zeros(8)
      for N in 1:8
          tp = 0
          for i in 1:N
              tp += (-1)^(i-1)*binomial(N, i)*transition["infected"]^i
          end
          tpi[N] = tp # The total probability of infection with N infected neighbors
      end
      ok::Int32 = 1
      infected::Int32 = 2
      dead::Int32 = 3
      isolated::Int32 = 4
      world = fill(ok, n, n)
      if seeding == :normal
          world[rand(n, n) .< initial["infected"]] .= infected
      end
      world[rand(n, n) .< initial["isolated"]] .= isolated
      if seeding == :center
          world[n ÷ 2, n ÷ 2] = infected
      end
    next = copy(world)
    aoi = fill(0, n, n) # Age of infection
      dud = transition["dud"]
      for day in 1:days
          for j in 2:n-1 for i in 2:n-1
              if world[i, j] == ok
                  if nif(i, j) > 0
                      if tpi[nif(i, j)] >= rand()
                          next[i, j] = infected
                          aoi[i, j] = day
                      end
                  end
              end
              if (world[i, j] == infected) && ((day - aoi[i, j]) == dud)
                  if rand() < transition["dead"]
                      next[i, j] = dead
                  end
              end
          end; end
          world = copy(next)
          push!(noi, sum(world[2:n-1, 2:n-1] .== infected))
          push!(nod, sum(world[2:n-1, 2:n-1] .== dead))
          if day > 4dud
              if noi[end] == noi[end - dud] && nod[end] == nod[end - dud]
                  return finish()
              end
          end
          if plotmode == :save
              plotfilename = @sprintf "%05d.png" day
              savefig(plotworld(world, noi, nod, worldgrad), plotfilename);
          elseif plotmode == :display
              display(plotworld(world, noi, nod, worldgrad))
          end
      end
      finish()
  end
  days = 2000
  pandemic(n, initial, transition, days; seeding=:normal, plotmode=:display)