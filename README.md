# ELE2035 MATLAB Coursework

This project contains a series of MATLAB simulations and statistical analyses completed as part of the ELE2035 coursework. The work focuses on probability distributions, data analysis, and wireless communication system modelling using Monte Carlo simulation techniques.

## Overview

The coursework is divided into two main sections:

- **Statistical Analysis of Random Data**
- **Simulation of a MISO Communication System**

MATLAB is used throughout to analyse datasets, visualise distributions, and evaluate system performance under different conditions.

---

## Question 1 - Statistical Analysis

This section investigates the statistical properties of two datasets (`x` and `y`).

### Key Tasks

- Compute **mean, variance, and skewness** of dataset `x`
- Generate and analyse the **Probability Density Function (PDF)**
- Compare empirical data with a **theoretical exponential distribution**
- Investigate the relationship between `x` and `y` using:
  - Scatter plots
  - Covariance
  - Correlation coefficient
- Model noise using:
  - Extraction of noise component `n = y - x`
  - Verification of **Gaussian (normal) distribution**
  - Independence testing between signal and noise

### Key Findings

- Dataset `x` is **highly positively skewed** and closely follows an **exponential distribution**
- Strong linear relationship between `x` and `y` (**correlation ≈ 0.84**)
- Noise component `n` is:
  - Approximately **zero-mean**
  - Follows a **Gaussian distribution**
  - **Independent** of the signal

---

## Question 2 - MISO System Simulation

This section models a **Multiple-Input Single-Output (MISO)** wireless system in the presence of interference.

### System Model

- Transmit antennas: `M`
- Transmit power: `P`
- Jamming power: `Pj`
- Channel model: Complex Gaussian (Rayleigh fading)
- Achievable rate:

```math
R = \log_2 \left(1 + \frac{P \|h\|^2}{P_j |g|^2 + 1} \right)
