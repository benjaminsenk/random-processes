# All processes with sliders. Needs one package: install.packages("shiny")
# In RStudio: open this file and press "Run App". In R: shiny::runApp()

library(shiny)
source("R/common.R", local = TRUE)
for (f in list.files(pattern = "^simulate\\.R$", recursive = TRUE)) source(f, local = TRUE)

# One entry per chapter: its sliders (input ids start with the chapter key) and
# how to draw it. `v("x")` is the current value of the slider "x".
chapters <- list(
  poisson = list(
    part = "1 Poisson", title = "1.1 Poisson",
    inputs = function(id) list(
      sliderInput(id("lambda"), "Rate λ", 0.2, 10, 2, 0.1),
      sliderInput(id("t_max"), "Time horizon", 1, 20, 10, 1)),
    draw = function(v) poisson_draw(v("lambda"), v("t_max"), v("n_paths"), n_sim = 2000)),

  mixed = list(
    part = "1 Poisson", title = "1.2 Random Poisson",
    inputs = function(id) list(
      selectInput(id("clock"), "Clock", c("exponential: a(t) = e^t - 1" = "exponential",
                                          "linear: a(t) = t" = "linear")),
      sliderInput(id("shape"), "Shape of V", 0.5, 10, 1, 0.5),
      sliderInput(id("rate"), "Rate of V", 0.5, 10, 1, 0.5),
      sliderInput(id("t_max"), "Time horizon", 0.5, 5, 3, 0.5)),
    draw = function(v) mixed_draw(v("t_max"), v("shape"), v("rate"), v("clock"),
                                  v("n_paths"), n_sim = 2000)),

  gw = list(
    part = "2 Branching", title = "2.1 Galton–Watson",
    inputs = function(id) list(
      sliderInput(id("m"), "Mean number of children m", 0.1, 2, 1.3, 0.05),
      selectInput(id("offspring"), "Offspring distribution", names(gw_offspring)),
      sliderInput(id("z0"), "Ancestors", 1, 20, 1, 1),
      sliderInput(id("n_gen"), "Generations", 2, 30, 15, 1)),
    draw = function(v) gw_draw(v("m"), v("offspring"), v("z0"), v("n_gen"),
                               v("n_paths"), n_sim = 2000)),

  yule = list(
    part = "2 Branching", title = "2.2 Yule",
    inputs = function(id) list(
      sliderInput(id("beta"), "Birth rate β", 0.1, 1.5, 1, 0.1),
      sliderInput(id("y0"), "Initial population", 1, 10, 1, 1),
      sliderInput(id("t_max"), "Time horizon", 1, 4, 4, 0.5)),
    draw = function(v) yule_draw(v("beta"), v("t_max"), v("y0"), v("n_paths"), n_sim = 1000)),

  pascal = list(
    part = "3 Bridges", title = "3.1 Pascal",
    inputs = function(id) list(
      selectInput(id("clock"), "Clock h", c("standard: h(t) = t" = "standard",
                                            "log: h(t) = log(1 + t)" = "log",
                                            "quadratic: h(t) = t^2" = "quadratic")),
      # The slider is h(t_max), so that no clock can make the process explode.
      sliderInput(id("h_max"), "Clock reading at the end, h(t)", 1, 5, 3, 0.25)),
    draw = function(v) {
      t_max <- round(pascal_clocks[[v("clock")]]$inv(v("h_max")), 2)
      pascal_draw(v("clock"), t_max, round(t_max / 2, 2), v("n_paths"), n_sim = 1500)
    })
)

chapter_tab <- function(key) {
  ch <- chapters[[key]]
  id <- function(x) paste(key, x, sep = "_")
  tabPanel(ch$title, value = key,
    h3(ch$title),
    do.call(flowLayout, c(ch$inputs(id), list(
      sliderInput(id("n_paths"), "Paths drawn", 1, 50, 20, 1),
      actionButton(id("again"), "New realisation")))),
    plotOutput(id("plot"), height = "400px"))
}

parts <- vapply(chapters, function(ch) ch$part, "")
menu <- unlist(lapply(unique(parts), function(p)
  c(list(p), lapply(names(chapters)[parts == p], chapter_tab))), recursive = FALSE)

ui <- fluidPage(
  title = "Random processes",
  h2("Random processes"),
  p(span("Blue", style = paste0("font-weight:bold;color:", BLUE)), "is simulated,",
    span("orange", style = paste0("font-weight:bold;color:", ORANGE)),
    "is theory, unless the legend says otherwise."),
  do.call(navlistPanel, c(list(id = "chapter", widths = c(2, 10)), menu)))

server <- function(input, output, session) {
  lapply(names(chapters), function(key) {
    v <- function(x) input[[paste(key, x, sep = "_")]]
    output[[paste0(key, "_plot")]] <- renderPlot({
      set.seed(1 + v("again"))   # same sliders, same picture, until the button is pressed
      three_panels()
      chapters[[key]]$draw(v)
    }, res = 100)
  })
}

shinyApp(ui, server)
