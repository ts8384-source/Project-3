# Project 3 – Confidence Interval Simulation

This project compares three confidence interval methods using repeated sampling:

- Asymptotic interval  
- Hoeffding interval  
- Custom intervals from `ci.m` (using options `num = 1..10`)

The goal is to measure how often each interval contains the true mean under different sample sizes and distributions.

## Overview

The simulation:

1. Generates random samples.  
2. Computes three confidence intervals for each sample.  
3. Checks whether each interval contains the true mean.  
4. Calculates the coverage probability for each method.  
5. Repeats this for all 10 custom interval definitions.

Distributions tested:

- Uniform  
- Bernoulli (p = 0.1, 0.5, 0.9)  
- Normal  
- Truncated Normal  

Sample sizes tested:
- 1000  

Confidence levels tested:  
- 0.05 
- 0.01  

## File Structure

Asymptotic.m              – Asymptotic confidence interval  
Hoeffding.m               – Hoeffding confidence interval  
ci.m                      – Custom interval definitions (num = 1..10)  
test_ci.m                 – Main simulation script  
sample_uniform.m          – Uniform sampler  
sample_bernoulli.m        – Bernoulli sampler  
sample_normal.m           – Normal sampler  
sample_normal_trunc.m     – Truncated normal sampler  
estimate_entropy.m        – Helper function  
ci_results.mat            – Optional saved results  

## How to Run

In MATLAB, navigate to the project folder and run:
test_ci
