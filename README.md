# Dang et al. (2025) Replication Project
A replication and extension project of an experiment analyzing gratitude interventions and their effects on well-being. This replication was completed as a part of the PSYC 201A Statistical Computing and Inference from Data I course at UC San Diego during the Fall of 2026.



> **Original Publication:**\
> Dang, A. V., Coles, N. A., Oishi, S., & McCullough, M. E. (2026). The efficacy of seven gratitude interventions for promoting subjective well-being. *The Journal of Positive Psychology*, *21*(3), 517–535. https://doi.org/10.1080/17439760.2025.2502483

## Authors
**Hew Yeh**\
Department of Psychology,\
University of California San Diego\
📬 mayeh@ucsd.edu

**Bria Long, PhD**\
Department of Psychology,\
University of California San Diego


# Repository Structure
```
.
┣━━ DataProcessing
┃   ┗━━ DataProcessingScript.ipynb
┣━━ data
┃   ┗━━ ProcessedData.csv
┣━━ original_paper
┃   ┗━━ original_paper.pdf
┣━━ writeup
┃   ┣━━ images
┃   ┃   ┗━━ ProposedSEM.png
┃   ┣━━ ReplicationReportTemplate.qmd
┃   ┣━━ ReplicationReportTemplate.pdf
┃   ┗━━ .gitignore
┣━━ index.html
┗━━ README.md
```
`./DataProcessing` holds the Jupyter notebook that was used to format the pre-processed data from jsPsych. `./data` holds the cleaned data, the original paper that this work is based on is available as a pdf in `./original_paper/original_paper.pdf`. For the replication report, that is under the `./writeup` folder. The `.qmd` file contains the R scripts for the main analyses.
`./index.html` is the HTML file which contains the JavaScript script (jsPsych) experiment for data collection.

# License
License: Creative Commons Attribution-NonCommercial (CC BY-NC)

# Updates
- **2026, December 1:** Data collection began in mid-November. As of December 1st, data collection has stopped. Data will be analyzed according to the pre-registered statistical analysis plan on Zenodo.
- **2026, November 18 at 2:54 PM**: Data collection began for the real pre-registered study. Pilot data used to test the code ($n=4$ participants) were discarded.

# DOI for Pre-Registration
[![DOI](https://zenodo.org/badge/github/1400610441.svg)](https://doi.org/10.5281/zenodo.24210710)
