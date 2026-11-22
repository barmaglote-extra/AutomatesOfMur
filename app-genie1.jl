module App

using GenieFramework
@genietools

@app begin
    @in name = "World"
end

function ui()
    [
        h1("Hello World!")
        p("Enter your name:")
        textfield("Your name", :name)
        p("Hello {{name}}!")
    ]
end

@page("/", ui)

end
