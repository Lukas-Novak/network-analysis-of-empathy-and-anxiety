# Load required libraries
library(ggplot2)
library(dplyr)

# Set a seed for reproducibility
set.seed(123)

# Generate random data for 20 variables
num_obs <- 1000

# Simulate age as a continuous variable
age <- rnorm(num_obs, mean = 40, sd = 10)

# Simulate sex as a binary categorical variable
sex <- sample(c("Male", "Female"), num_obs, replace = TRUE)

# Simulate BMI as a continuous variable
bmi <- rnorm(num_obs, mean = 25, sd = 5)

# Simulate other variables (add more as needed)
# Example 1: Simulate a binary categorical variable
smoker <- sample(c("Yes", "No"), num_obs, replace = TRUE)

# Example 2: Simulate an ordinal categorical variable
education <- sample(c("High School", "Bachelor's", "Master's", "Ph.D."), num_obs, replace = TRUE, prob = c(0.2, 0.4, 0.3, 0.1))

# Example 3: Simulate a continuous variable
income <- rnorm(num_obs, mean = 50000, sd = 10000)
# Age <- rnorm(num_obs, mean = 30, sd = 10)
# IQ <- rnorm(num_obs, mean = 100, sd = 12)
# BFI_N <- rnorm(num_obs, mean = 20, sd = 5)
# BFI_A <- rnorm(num_obs, mean = 22, sd = 6)

# Generate additional continuous variables (up to a total of 20)
var_count <- 7  # Number of additional continuous variables
additional_continuous_vars <- replicate(var_count, rnorm(num_obs))

# Combine all variables into a data frame
data <- data.frame(age, sex, bmi, smoker, education, income, additional_continuous_vars)

# model <- lm(bmi ~ age + sex + smoker + education + income + ., data = data)

# Fit a regression model (you can choose the variables you want to include)
model <- lm(bmi ~ age + sex + smoker + education + income, data = data)

# Get summary statistics of the model
summary(model)

# Plot results using ggplot2
# For example, you can plot the relationship between age and BMI
ggplot(data, aes(x = age, y = bmi)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Regression of BMI on Age",
       x = "Age",
       y = "BMI")
