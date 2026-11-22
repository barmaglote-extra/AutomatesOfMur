module App

using GenieFramework
using PlotlyBase

@genietools

# Данные для графика
x = range(0, 2π, length=200)

@app begin
    # Параметры, которыми управляет пользователь
    @in A = 2.0
    @in B = 1.0

    # Данные графика
    @out trace = [PlotlyBase.scatter(
        x=collect(x),
        y=2 .* sin.(x),
        mode="lines",
        name="f(x)"
    )]

    @out layout = PlotlyBase.Layout(
        title="f(x) = A * sin(B * x)",
        xaxis=PlotlyBase.attr(title="x"),
        yaxis=PlotlyBase.attr(title="f(x)")
    )

    # Пересчитываем график при изменении параметров
    @onchange A, B begin
        trace = [PlotlyBase.scatter(
            x=collect(x),
            y=A .* sin.(B .* x),
            mode="lines",
            name="f(x)"
        )]
    end
end

function ui()
    [
        h1("Interactive function")
        p("Amplitude (A)")
        slider(0.5:0.5:4.0, :A)
        p("Frequency (B)")
        slider(0.5:0.5:3.0, :B)
        plot(:trace, layout=:layout)
    ]
end

@page("/", ui)

end
