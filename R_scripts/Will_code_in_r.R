#----------------------------------------------------------------------------------.
# THERE IS NEED TO CHANGE NUMBER 457 ACCORDING ACTUAL NUMBER OF COLUMNS !!!
#----------------------------------------------------------------------------------.

# Clear workspace and close all plots
rm(list=ls())
graphics.off()

# Load necessary libraries
library(readxl)
library(ggplot2)  # Added for ggplot2 plotting
library(pls)      # For PLS regression

# Load the data from Excel file
file <- './MRI_results/Extracted_ROIs_sbm/Data_for_Will/xlsx_with_ROI_atlases_merged_Schaefer2018_600Parcels.xlsx'
T <- readxl::read_excel(file) %>% relocate(TEQ,.before = 2)

# Extract TEQ column and plot it using ggplot2
y <- T$TEQ
ggplot(data.frame(Subject = 1:length(y), TEQ = y), aes(x = Subject, y = TEQ)) +
  geom_point() +
  labs(x = 'Subject', y = 'TEQ', title = 'TEQ Plot') +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))

# Standardize the columns 2 to 457 of the data 
X <- as.matrix(T[, 3:457])
#X <- as.matrix(T[, 3:1808])
N <- nrow(X)
P <- ncol(X)
for (p in 1:P) {
  m <- mean(X[, p], na.rm = TRUE)
  s <- sd(X[, p], na.rm = TRUE)
  X[, p] <- (X[, p] - m) / s
}

# Get variable names
varnames <- names(T)

# Create a list to store data
D <- list(X = X, y = y, varnames = varnames, T = T)

# Save the data
save(D, file = 'destrieux_data.RData')

#-------------------------------------------------------------------------------------d
# Clear workspace and close all plots
rm(list=ls())
graphics.off()

# Load the data
load('destrieux_data.RData')

N <- nrow(D$T)
P <- ncol(D$X)

# Add a column of ones to the dataset
X <- cbind(D$X[, 1:60], rep(1, N))

# Select N-2 features with smallest p-values
pval <- numeric(P)
for (p in 1:P) {
  temp <- cor.test(D$X[, p], D$y)
  pval[p] <- temp$p.value
}

s1_ind <- order(pval)[1:(N-2)]
Xsel <- cbind(D$X[, s1_ind], rep(1, N))
s1_names <- D$varnames[s1_ind]

# Stepwise multiple regression
fit <-  MASS::stepAIC(lm(D$y ~ ., data = as.data.frame(Xsel)), direction = "both", trace = FALSE)

#...........Replicating MATLAB results.............
# Combine the selected features and response variable into a new data frame
# data_for_model <- data.frame(y = D$y, Xsel)
# 
# # Fit the linear model
# model_mt <- lm(y ~ ., data = data_for_model)
# 
# # Apply forward stepwise regression
# fit_mt <- ols_step_forward_p(model_mt, penter = 0.05)  # Adjust penter as per MATLAB's setting
# 
# fit_mt$model %>% summary()
#...................................................

# Get the selected features
selected_features <- names(coef(fit))
selected_features <- selected_features[-1] # Remove intercept
cat('Selected features:', selected_features, '\n')

# Fit the final model
final_model <- lm(D$y ~ ., data = as.data.frame(Xsel[, selected_features]))
summary(final_model) # very high R2! But maybe due to multicolinearity?
car::vif(final_model) # yes :--( lm can not be used 

# Plot fitted versus actual using ggplot2
yhat <- predict(final_model)
data <- data.frame(Actual = D$y, Fitted = yhat)
ggplot(data, aes(x = Actual, y = Fitted)) +
  geom_point() +
  geom_smooth(method = lm, color = "blue", se = FALSE) +
  labs(x = 'Actual', y = 'Fitted', title = sprintf('R-squared = %1.2f', summary(final_model)$r.squared)) +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))

#------------------------------------------------------------------------------------------------------------.
# [Continue with the PLS regression part of your original code, replacing plot functions with ggplot2 as needed]
#------------------------------------------------------------------------------------------------------------.
# Clearing workspace and closing all plots
rm(list=ls())
graphics.off()

# Loading the saved data
load('destrieux_data.RData')

N <- nrow(D$T)
P <- ncol(D$X)

# Performing Partial Least Squares Regression
ncomp <- 1
pls_result <- pls::plsr(D$y ~ ., data = as.data.frame(D$X), ncomp = ncomp)

# Plotting Loadings using ggplot2
loadings <- data.frame(Regressor = 1:P, Loading = pls_result$loadings[,1])
ggplot(loadings, aes(x = Regressor, y = Loading)) +
  geom_point() +
  labs(x = 'Regressor', y = 'Loading', title = 'Loadings') +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))

# Extracting and plotting beta coefficients using ggplot2
beta <- coef(pls_result, ncomp = ncomp)
beta_df <- data.frame(Regressor = 1:length(beta[-1,,1]), Beta = beta[-1,,1])
ggplot(beta_df, aes(x = Regressor, y = Beta)) +
  geom_point() +
  labs(x = 'Regressor', y = 'Beta', title = 'Beta Coefficients') +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))

# Calculating fitted values and plotting fitted vs actual using ggplot2
X <- cbind(rep(1, N), D$X)
#yhat <- X %*% beta
yhat <- predict(pls_result)
yhat <- yhat %>% as_tibble() %>% rename(Predicted_values = `D$y.1 comps`)

fitted_data <- data.frame(Actual = D$y, Fitted = yhat$Predicted_values)
ggplot(fitted_data, aes(x = Actual, y = Fitted)) +
  geom_point() +
  geom_smooth(method = lm, color = "blue", se = FALSE) +
  labs(x = 'Actual', y = 'Fitted', title = 'Fitted vs Actual (PLS Regression)') +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))

# Calculating R-squared
unexp_vary <- sd(D$y - yhat$Predicted_values)^2
vary <- sd(D$y)^2
r2 <- 1 - unexp_vary / vary
print(paste("R-squared:", r2))

#-----------------------------------------------------------------------------------------------------------.
# Clearing workspace and closing all plots
rm(list=ls())
graphics.off()

# Loading the saved data
load('destrieux_data.RData')

# Selecting features based on p-value threshold
pval <- numeric(P)
for (p in 1:P) {
  temp <- cor.test(D$X[, p], D$y)
  pval[p] <- temp$p.value
}

pval_thresh <- 0.01
ind <- which(pval < pval_thresh)
Np <- length(ind)
Xsel <- cbind(D$X[, ind], rep(1, N))
cat('Selected features:\n')
print(D$varnames[ind])

# Fitting a multiple regression model with selected features
final_model <- lm(D$y ~ ., data = as.data.frame(Xsel))
summary(final_model)

# Plotting fitted values vs actual values using ggplot2
yhat <- predict(final_model)
fitted_vs_actual <- data.frame(Actual = D$y, Fitted = yhat)
ggplot(fitted_vs_actual, aes(x = Actual, y = Fitted)) +
  geom_point() +
  geom_smooth(method = lm, color = "blue", se = FALSE) +
  labs(x = 'Actual', y = 'Fitted', title = sprintf('R-squared = %1.2f', summary(final_model)$r.squared)) +
  theme_minimal() +
  theme(panel.grid.major = element_line(color = "grey80"))
#---------------------------------------------------------------------------------------------------------.

