# Causal Inference on Remote Work: Replicating Bloom et al. (2014)

A replication of the landmark paper *"Does Working from Home Work? Evidence from a Chinese Experiment"* (Bloom et al., 2014, Quarterly Journal of Economics). This project validates the original authors' findings using both standard econometric software (Stata) and modern data science stacks (Python/Pandas), demonstrating cross-platform proficiency in causal inference.

## Overview

The original paper analyzes a Randomized Control Trial (RCT) conducted at Ctrip, a 16,000-employee travel agency. Call center employees who volunteered to work from home were randomly assigned to either work from home or remain in the office for nine months. 

This repository successfully replicates the core regression tables, verifying that working from home led to a highly significant 13% performance increase, driven by a combination of more minutes worked per shift and more calls per minute.

## Repository Architecture

* `data/`: Contains the original experimental datasets.
  * `performance_during_exper.dta`: Panel data tracking daily performance metrics (calls, minutes worked) for the control and treatment groups.
  * `summary_volunteer.dta`: Cross-sectional demographic and baseline data for the volunteers.
* `scripts/`: Contains the replication code.
  * `table1_replication.do`: Stata code replicating the baseline summary statistics and balance checks.
  * `table2_replication.ipynb`: Python (Jupyter Notebook) replicating the main experimental impact regressions.
* `docs/`: Contains the original QJE publication and our detailed project documentation outlining the methodology.

## Methodological Focus

This replication highlights proficiency in:
* **Randomized Control Trials (RCTs):** Analyzing treatment vs. control group variations.
* **Panel Data Econometrics:** Handling time-series cross-sectional data to isolate performance shifts.
* **Causal Inference:** Utilizing Difference-in-Differences (DiD) logic within an experimental framework to isolate the true effect of remote work.

## Acknowledgments

This replication project was originally completed as a collaborative university project at the Lahore University of Management Sciences (LUMS). 

**Project Team:**
* **Qutab Muhammad**
* **Jazim Ali** 
* **Chaudhary Hamza Irfan** 
* **Asma Bilal Naqeeb** 

## Installation and Replication

1. Clone the repository:
```bash
git clone [https://github.com/qtbeeee/causal-inference-wfh.git](https://github.com/qtbeeee/causal-inference-wfh.git)
cd causal-inference-wfh

