# Getting and Cleaning Data Project

This repo has my work for the course project of Getting and Cleaning Data.

## Files

- `run_analysis.R` : R script that reads the UCI HAR dataset, merges train and test data, extracts mean and std columns, puts descriptive names, and saves the final tidy data.
- `tidy_data.txt` : the final tidy dataset produced by the script.
- `CodeBook.md` : explains the data, variables, and steps used to clean it.

## How it works

1. Put the zip file `UCI_HAR_Dataset.zip` in the working directory (or extract `UCI HAR Dataset` folder there).
2. Run the script:

```R
source("run_analysis.R")