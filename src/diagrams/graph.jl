using Plots
using Graphs
using GraphRecipes

relatives = ["Mama", "Papa", "Sasha", "Masha"]

println(length(relatives))

chain = SimpleGraph(length(relatives))

relatives_dict = Dict(name => i for (i, name) in enumerate(relatives))

function addEdge(pred, post)
    println(pred, " ", relatives_dict[pred], " -> ", post, " ", relatives_dict[post])
    add_edge!(chain, relatives_dict[pred], relatives_dict[post])
end

addEdge("Mama", "Sasha")
addEdge("Mama", "Masha")
addEdge("Mama", "Papa")
addEdge("Papa", "Masha")
addEdge("Papa", "Sasha")

graphplot(chain; names=relatives, nodeshape=:rect, fontsize=5, nodesize=0.14, method=:stress)