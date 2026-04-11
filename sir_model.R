create_sir_simulator <- function(population_size = 1000) {
  function(beta_val, gamma_val, initial_infected, distancing_enabled) {
    N <- population_size
    beta_default <- beta_val
    gamma_default <- gamma_val
    beta <- beta_val
    gamma <- gamma_val
    
    threshold_percent <- 0.1
    beta_reduced <- beta * 0.5
    
    S <- N - initial_infected
    I <- initial_infected
    R <- 0
    
    S_vec <- numeric()
    I_vec <- numeric()
    R_vec <- numeric()
    
    day <- 0
    S_vec[day + 1] <- S
    I_vec[day + 1] <- I
    R_vec[day + 1] <- R
    
    distancing_active <- FALSE
    
    while (I >= 0.5) {
      if (distancing_enabled && !distancing_active && I >= threshold_percent * N) {
        beta <- beta_reduced
        distancing_active <- TRUE
      }
      
      new_infected <- beta * S * I / N
      new_recovered <- gamma * I
      
      new_infected <- min(new_infected, S)
      
      S <- S - new_infected
      I <- I + new_infected - new_recovered
      R <- R + new_recovered
      
      S <- max(S, 0)
      I <- max(I, 0)
      R <- max(R, 0)
      
      day <- day + 1
      S_vec[day + 1] <- S
      I_vec[day + 1] <- I
      R_vec[day + 1] <- R
    }
    
    days <- 0:day
    peak_infected <- max(I_vec)
    peak_day <- which.max(I_vec) - 1
    total_affected <- R_vec[length(R_vec)] + I_vec[length(I_vec)]
    total_days <- day
    
    list(
      days = days,
      S_vec = S_vec,
      I_vec = I_vec,
      R_vec = R_vec,
      peak_infected = peak_infected,
      peak_day = peak_day,
      total_affected = total_affected,
      total_days = total_days,
      distancing_active = distancing_active,
      beta_used = if(distancing_active) beta_reduced else beta_default,
      gamma_used = gamma_default
    )
  }
}

simulate <- create_sir_simulator(1000)

N <- 1000
beta_default <- 0.3
gamma_default <- 0.1
I0_default <- 1

cat("SIR Epidemic Simulator\n")
cat("Population size:", N, "\n")

beta_input <- readline(prompt = paste("Enter transmission rate (beta) [default", beta_default, "]: "))
beta <- if (beta_input == "") beta_default else as.numeric(beta_input)

gamma_input <- readline(prompt = paste("Enter recovery rate (gamma) [default", gamma_default, "]: "))
gamma <- if (gamma_input == "") gamma_default else as.numeric(gamma_input)

I0_input <- readline(prompt = paste("Enter initial infected count [default", I0_default, "]: "))
I0 <- if (I0_input == "") I0_default else as.numeric(I0_input)

distancing_choice <- readline(prompt = "Enable social distancing? (y/n) [default n]: ")
distancing <- if (distancing_choice == "") FALSE else tolower(distancing_choice) == "y"

result <- simulate(beta, gamma, I0, distancing)

cat("\n--- Simulation Results ---\n")
cat("Parameters used:\n")
cat("  Beta  :", result$beta_used, 
    if (result$distancing_active) "(after distancing)" else "", "\n")
cat("  Gamma :", result$gamma_used, "\n")
cat("  Initial infected:", I0, "\n")
if (distancing && result$distancing_active) {
  cat("  Social distancing triggered at 10% infected\n")
}
if (distancing && !result$distancing_active) {
  cat("  Social distancing enabled but never triggered\n")
}

cat("\n--- Epidemic Statistics ---\n")
cat("Peak infected count:", round(result$peak_infected), "\n")
cat("Day of peak:", result$peak_day, "\n")
cat("Total affected (ever infected):", round(result$total_affected), "\n")
cat("Total duration (days):", result$total_days, "\n")

cat("\n--- Final Population State ---\n")
cat("Susceptible (S):", round(result$S_vec[length(result$S_vec)]), 
    sprintf("(%.1f%%)", result$S_vec[length(result$S_vec)] / N * 100), "\n")
cat("Infected (I):", round(result$I_vec[length(result$I_vec)]), 
    sprintf("(%.1f%%)", result$I_vec[length(result$I_vec)] / N * 100), "\n")
cat("Recovered (R):", round(result$R_vec[length(result$R_vec)]), 
    sprintf("(%.1f%%)", result$R_vec[length(result$R_vec)] / N * 100), "\n")

plot(result$days, result$S_vec, type = "l", col = "blue", ylim = c(0, N),
     xlab = "Day", ylab = "Number of individuals",
     main = "SIR Epidemic Curve", lwd = 2)
lines(result$days, result$I_vec, col = "red", lwd = 2)
lines(result$days, result$R_vec, col = "green", lwd = 2)
legend("topright", legend = c("Susceptible", "Infected", "Recovered"),
       col = c("blue", "red", "green"), lty = 1, lwd = 2)
grid()