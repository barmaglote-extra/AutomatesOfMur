using Unitful, Plots, Latexify
mass = 6.3u"kg"
velocity = (0:0.05:1)u"m/s"
KE = mass .* velocity.^2 ./2

#plot(velocity, KE; lw=3, legend=:topleft, label="Kinetic Energy", xlabel="\\textrm{Velocity}", ylabel="\\textrm{KE}", unitformat=latexroundunitlabel)
plot(velocity, KE; lw=3, legend=:topleft, label="Kinetic Energy", xlabel="Velocity", ylabel="KE")