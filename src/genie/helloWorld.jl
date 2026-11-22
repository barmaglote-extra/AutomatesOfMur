module App

using GenieFramework
@genietools

function ui()
    [
        h1("Hello World!")
        p("My first application on Julia!")
    ]
end

@route("/", ui)

end
