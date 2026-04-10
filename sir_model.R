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

distancing_choice <- readline(prompt = "Enable social distancing? (y/n): ")
distancing <- tolower(distancing_choice) == "y"

threshold_percent <- 0.1
beta_reduced <- beta * 0.5

S <- N - I0
I <- I0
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
  if (distancing && !distancing_active && I >= threshold_percent * N) {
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

cat("\n--- Simulation Results ---\n")
cat("Parameters used:\n")
cat("  Beta  :", if (distancing_active) beta_reduced else beta_default, 
    if (distancing_active) "(after distancing)" else "", "\n")
cat("  Gamma :", gamma_default, "\n")
cat("  Initial infected:", I0_default, "\n")
if (distancing) {
  cat("  Social distancing triggered at", threshold_percent * 100, "% infected\n")
}
cat("\nPeak infected count:", round(peak_infected), "\n")
cat("Day of peak:", peak_day, "\n")
cat("Total affected (ever infected):", round(total_affected), "\n")
cat("Total duration (days):", total_days, "\n")
cat("Final susceptible:", round(S_vec[length(S_vec)]), "\n")

plot(days, S_vec, type = "l", col = "blue", ylim = c(0, N),
     xlab = "Day", ylab = "Number of individuals",
     main = "SIR Epidemic Curve", lwd = 2)
lines(days, I_vec, col = "red", lwd = 2)
lines(days, R_vec, col = "green", lwd = 2)
legend("topright", legend = c("Susceptible", "Infected", "Recovered"),
       col = c("blue", "red", "green"), lty = 1, lwd = 2)
grid()