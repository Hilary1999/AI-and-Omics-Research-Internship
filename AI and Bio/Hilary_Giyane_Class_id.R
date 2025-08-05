# 1. Load the dataset from the CSV file
data <- read.csv(file = "patient_info.csv", stringsAsFactors = FALSE)
data 

#Check  for missing values
is.na(data)

#Check for duplicate
duplicated(data)

#Inspect the initial structure of the dataset
str(data)

# The summary() function provides descriptive statistics for each column.
summary(data)

#Identify and correct data types
data$gender <- as.factor(data$gender)
data$diagnosis <- as.factor(data$diagnosis)
data$smoker <- as.factor(data$smoker)

# To Create a new variable for smoking status as a binary factor
# We use the ifelse() function to create a new column 'smoker_binary'.
# It checks if the 'smoker' column is "Yes". If true, it assigns 1, otherwise 0.
# We then convert this new variable to a factor.
data$smoker_binary <- as.factor(ifelse(data$smoker == "Yes", 1, 0))

# To Create a new variable for gender status as a binary factor
# We use the ifelse() function to create a new column 'gender'.
# It checks if the 'gender' column is "Male or Female". If it is Male, we assigns 1, otherwise 0.
# We then convert this new variable to a factor.
data$gender <- as.factor(ifelse(data$gender == "Male", 1, 0))

# To Create a new variable for smoking status as a diagnosis
# We use the ifelse() function to create a new column 'diagnosis'.
# It checks if the 'diagnosis' column is "Cancer". If the value is Cancer, it assigns 1, otherwise 0.
# We then convert this new variable to a factor.
data$diagnosis <- as.factor(ifelse(data$diagnosis == "Cancer", 1, 0))


# Inspect the structure of the dataset again after the changes
str(data)

# The summary() now shows factor levels for the categorical variables.
summary(data)

# You can also view the first few rows of the cleaned data
head(data)
data
