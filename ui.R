#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)

# Define UI for application that draws a histogram
fluidPage(

    # Application title
    titlePanel("Calculator"),

     sidebarLayout(
        sidebarPanel(
            numericInput("first", "First number", value = 0,max=2147483647, step=2.225074e-308),
            selectInput(
              "operator",
              "Operator",
              c("+","-","*","/"),
              selected = NULL,
              multiple = FALSE,
              selectize = TRUE,
              width = NULL,
              size = NULL
            ),
            numericInput("second", "Second number", value = 0,max=2147483647, step=2.225074e-308),
            submitButton("Calculate")
            
            ),
         
      
         mainPanel(
          p("Choose the two numbers you would like to perform a calculation on
            by typing them into the 'First Number' and 'Second Number' boxes. Use
            the dropdown menu to select an operator and press 'Calculate' to see the result."),
           h2("Result:"), textOutput("result")
        )
    )
)
