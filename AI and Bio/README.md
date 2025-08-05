Patient Data Analysis and Preprocessing
Overview
This repository contains an R script for performing initial data exploration, cleaning, and preprocessing on a patient information dataset. The goal of this script is to prepare the raw data for subsequent analysis by ensuring data integrity, correcting data types, and transforming key categorical variables into a binary format suitable for statistical modeling or machine learning.

Files
patient_info.csv: The raw dataset containing information on patient IDs, age, gender, diagnosis, BMI, and smoking status.

analyze_data.R: The R script that performs all the data loading, inspection, and transformation steps.


Script Overview
The R script analyze_data.R performs the following key steps:

Data Loading: The patient_info.csv file is loaded into an R data frame. The stringsAsFactors = FALSE argument is used to prevent character strings from being automatically converted to factors, allowing for more control over data type conversions later.

Initial Inspection: The script performs checks for missing values and duplicates and inspects the initial structure (str()) and summary statistics (summary()) of the dataset to identify potential issues.

Data Type Correction: The gender, diagnosis, and smoker columns are explicitly converted to factor data types, which is more appropriate for categorical variables.

Feature Engineering: New binary factor columns are created to represent key patient characteristics.

smoker_binary: Created from the smoker column, where "Yes" is encoded as 1 and "No" is encoded as 0.

gender_binary: Created from the gender column, where "Male" is encoded as 1 and all other values are encoded as 0.

diagnosis_binary: Created from the diagnosis column, where "Cancer" is encoded as 1 and all other values are encoded as 0.

Final Inspection: The script concludes by displaying the updated structure (str()) and summary (summary()) of the cleaned data frame to confirm that all transformations were successful.

How to Use
To use this script, ensure both patient_info.csv and analyze_data.R are in the same directory. Then, you can run the script from within your R environment or an R IDE like RStudio:

# Source the R script to run all commands
source("analyze_data.R")

# The 'data' object will now contain the cleaned and transformed dataset
head(data)
