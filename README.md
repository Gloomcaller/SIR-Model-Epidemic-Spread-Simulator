# SIR Epidemic Simulator

A simple epidemic spread simulator using the classic SIR (Susceptible-Infected-Recovered) model.
Simulate disease outbreaks, explore parameters, and visualize epidemic curves with base R graphics.

## Overview

SIR Epidemic Simulator is a lightweight R application designed for students, researchers, and educators interested in epidemiological modeling. Using the compartmental SIR model, this tool provides an interactive way to simulate disease spread through a population, adjust transmission and recovery parameters, and observe how interventions like social distancing affect outbreak dynamics.

## Features

- **Interactive parameter input** – Set transmission rate (β), recovery rate (γ), and initial infected count
- **Social distancing simulation** – Optional intervention that reduces transmission after reaching a threshold
- **Complete SIR tracking** – Monitor Susceptible, Infected, and Recovered populations day by day
- **Comprehensive statistics** – View peak infected count, day of peak, total affected, epidemic duration, and final population state
- **Epidemic curve visualization** – Clean base R plots showing S, I, and R trajectories over time
- **Closure-based architecture** – Demonstrates functional programming concepts with a function factory design
- **Percentage breakdown** – Final population state shown as both absolute numbers and percentages

## Screenshots

**Interactive Console and Output**  
![Console](gitmedia/Console.png)

**Example Simulation Envirement Data**  
![Results summary](gitmedia/EnvData.png)

**SIR Epidemic Curve Plot**  
![Epidemic curve](gitmedia/Rplot.png)

**Work Envirement in posit.cloud**  
![Distancing scenario](gitmedia/Envirement.png)

## Model Parameters

The SIR model uses the following parameters:

- **β (beta)** – Transmission rate: probability of disease transmission per contact
- **γ (gamma)** – Recovery rate: proportion of infected recovering per day (1/duration)
- **R₀** – Basic reproduction number: β/γ, indicates how many people one infected person infects on average

Default population size: 1000 individuals

## Installation & Setup

### 1. Install R
Download and install R (≥ 4.0.0) from [CRAN](https://cran.r-project.org/).

### 2. Install RStudio (Optional)
Download RStudio Desktop from [posit.co](https://posit.co/download/rstudio-desktop/).

### 3. Clone Repository & Run the Simulator
Open `sir_simulator.R` in RStudio or run directly in R console:
```r
source("sir_simulator.R")
```

### 4. Online Alternative I Recommend
Use [posit.cloud](https://posit.cloud) to create a new project and paste the script directly (no installation required).

## Usage

1. **Launch the script** in R, RStudio, or posit.cloud
2. **Enter parameters** when prompted (press Enter for defaults):
   - Transmission rate β (default: 0.3)
   - Recovery rate γ (default: 0.1)
   - Initial infected count (default: 1)
   - Social distancing option y/n (default: n)
3. **Review console output** showing:
   - Parameters used
   - Epidemic statistics (peak, duration, total affected)
   - Final population state with percentages
4. **Examine the plot** showing SIR curves over time
5. **Experiment** with different parameters to see how they affect outbreak dynamics

### Example Scenarios

**Mild outbreak (R₀ ≈ 1.5):**
- β = 0.15, γ = 0.1
- Slower spread, lower peak, longer duration

**Severe outbreak (R₀ ≈ 4.0):**
- β = 0.4, γ = 0.1
- Rapid spread, high peak, shorter duration

**With social distancing:**
- Enable distancing (y), triggered at 10% infected
- β reduced by 50% after threshold reached

## License

This project is licensed under the **MIT License**.  
See the [LICENSE](LICENSE) file for more details.
