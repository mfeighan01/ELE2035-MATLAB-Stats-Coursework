# ELE2035-MATLAB-Stats-Coursework
This repository contains the MATLAB source code and LaTeX report for the ELE2035 coursework. The project is divided into two core phases: empirical data analysis and the performance evaluation of a Multiple-Input Single-Output (MISO) communication system under jamming conditions.
Project Overview
Part 1: Statistical Data Analysis

    Exploratory Data Analysis: Calculation of Mean, Variance, and Skewness for large-scale datasets.

    Distribution Fitting: Comparison of empirical data against theoretical models (Exponential and Gaussian).

    Bivariate Analysis: Investigation of signal-to-noise relationships using Scatter Plots, Covariance, and PMCC to verify independence and correlation.

Part 2: MISO System Performance

    Monte Carlo Simulation: Generation of 100,000 realizations to simulate real-world channel fading.

    Link Budget & Rate Analysis: Calculation of achievable rates in the presence of an active jammer.

    Outage Probability: Analysis of system robustness based on target thresholds.

    Antenna Scaling: Comparative study of M=2 vs. M=50 antennas to demonstrate the impact of spatial diversity and rate stability (averaging effects) against interference.

Technical Stack

    Simulation: MATLAB (Signal Processing Toolbox)

    Documentation: LaTeX (Scientific typesetting, amsmath, listings)

Option 2: The "Quick Specs" Version (Concise)
MATLAB Communication System Analysis

A study on statistical signal processing and MISO (Multiple-Input Single-Output) system robustness.
Key Features

    Monte Carlo Simulations: 100k iterations to model complex Gaussian channels.

    Interference Modeling: Evaluated system performance under varying Jammer Power (PJ​) and Antenna counts (M).

    Statistical Verification: PDF/CDF generation, Skewness analysis, and Correlation matrices to isolate noise components.

    LaTeX Integrated: The full report is typeset in LaTeX with integrated MATLAB code blocks for reproducibility.

Results at a Glance

    MISO Scaling: Increasing antennas from 2 to 50 significantly mitigates jamming, reducing outage probability from ~28% to <1% even under high-interference scenarios (PJ​=100).

    Noise Profile: Extracted noise component verified as Zero-Mean Gaussian and linearly independent of the source signal.
