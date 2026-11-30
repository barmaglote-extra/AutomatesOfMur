using Plots, Measurements
mass = 6.3u"kg" ± 0.5u"kg"
velocity = (0:0.05:1)u"m/s"
KE = mass .* velocity.^2 ./ 2

plot(velocity, uconvert.(u"J", KE); lw=2, legend=:topleft, label="Kinetic Energy", xlabel="Velocity", ylabel="KE")