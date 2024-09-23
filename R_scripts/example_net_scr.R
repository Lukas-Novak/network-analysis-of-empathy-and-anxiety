library(dplyr)
library(bootnet)
library(Rgraphviz)
library(haven)

dat_vacc <- haven::read_sav(choose.files())


net_dat =drop_na(dat_vacc[, c("OASIS_1",
                                  "TEQ_1","Gender",
                                  "KMSS_1")]) %>% dplyr::mutate_if(is.double, as.factor) %>% as.data.frame()

net_dat_freq = tidyr::drop_na(dat_vacc %>% 
                                select(c("OASIS_2",
                                         "TEQ_1","TEQ_3","TEQ_5","TEQ_16","TEQ_CON_2","TEQ_CON_4","TEQ_CON_14",
                                         "KMSS_1",
                                         "Gender","Age"))) %>% mutate(across(c("OASIS_2",
                                                                               "TEQ_1","TEQ_3","TEQ_5","TEQ_16","TEQ_CON_2","TEQ_CON_4","TEQ_CON_14",
                                                                               "KMSS_1",
                                                                               "Gender"), ~as.factor(.))) %>% zap_formats()

net_dat_freq %>% str()

#dag = model2network("[A][B][C][D][D|A:H][F|B:C][E|B:D][G|A:D:E:F]")

#dag_up =  model2network("[TEQ_3][TEQ_CON_14|TEQ_3][TEQ_5|TEQ_3:TEQ_CON_14][TEQ_16|TEQ_3:TEQ_5:TEQ_CON_14][TEQ_CON_4|TEQ_3:TEQ_5:TEQ_CON_14][TEQ_1|TEQ_5:TEQ_16:TEQ_CON_4][KMSS_1|TEQ_CON_4][TEQ_CON_2|TEQ_1:TEQ_5:TEQ_16:TEQ_CON_14][OASIS_2|TEQ_CON_2:KMSS_1][Gender|OASIS_2:TEQ_5:TEQ_CON_2]")

model_string <- model2network("[Age][Gender][TEQ_3][TEQ_CON_14|TEQ_3][TEQ_5|TEQ_3:TEQ_CON_14:Gender][TEQ_16|TEQ_3:TEQ_5:TEQ_CON_14][TEQ_CON_4|TEQ_3:TEQ_5:TEQ_CON_14][TEQ_1|TEQ_5:TEQ_16:TEQ_CON_4][KMSS_1|TEQ_CON_4][TEQ_CON_2|TEQ_1:TEQ_5:TEQ_16:TEQ_CON_14:Gender][OASIS_2|TEQ_CON_2:KMSS_1:Gender]")
                            
model_string %>% plot()

bn = hc(net_dat_freq ,debug = T, model_string)

bn %>% plot()

fitted = bn.fit(model_string, net_dat_freq)



evidence <- list(KMSS_1 = "3", Gender = "1")
cpquery_result <- cpquery(fitted, (OASIS_2 == "4"), evidence, method = "lw")

library(bnlearn)

# Assuming 'fitted' is your fitted Bayesian network

# Possible values for KMSS_1 and Gender
kmss_values <- 1:7
gender_values <- 1:2

# Initialize variables to store the results
max_probability <- -1
best_combination <- c()

# Iterate over all combinations of KMSS_1 and Gender
for (kmss in kmss_values) {
  for (gender in gender_values) {
    # Set evidence for this combination
    evidence <- list(KMSS_1 = as.character(kmss), Gender = as.character(gender))
    
    # Perform the conditional probability query
    probability <- cpquery(fitted, (OASIS_2 == "4"), evidence, method = "lw")
    
    # Check if this probability is the highest so far
    if (probability > max_probability) {
      max_probability <- probability
      best_combination <- c(KMSS_1 = kmss, Gender = gender)
    }
  }
}

# Print the best combination and its probability
print(best_combination)
print(max_probability)


graphviz.chart(fitted, type = "barchart", grid = TRUE, bar.col = "darkgreen", bg = "transparent",
                  strip.bg = "lightskyblue")

graphviz.chart(fitted, type = "barprob", grid = TRUE, bar.col = "darkgreen",
                  strip.bg = "lightskyblue")


bn %>% plot()

e = bn.fit(bn, net_dat)

graphviz.plot(e, main = "Bayesian Network for Premium Plan Signup")

Rgraphviz::plot(bn)

graphviz.plot(bn,
              layout = "dot")

graphviz.chart(e, type = "barprob", layout = "dot")

bn.fit.qqplot(e)



net = dat_vacc %>% estimateNetwork(
  default = "EBICglasso",
  data = net_dat_freq,
  corMethod = "spearman"
  )

net %>% plot()


# Install and load the bnlearn package
install.packages(c("bnlearn", "boot"))
library(bnlearn)
library(boot)

# Install and load required packages
install.packages(c("bnlearn", "boot"))
library(bnlearn)
library(boot)

# Simulate data
set.seed(123)
n <- 1000
education <- rnorm(n, mean=12, sd=2)
socio_economic <- rnorm(n, mean=50, sd=10)
IQ <- 50 + 0.5 * education + 0.3 * socio_economic + rnorm(n, mean=0, sd=5)
data <- data.frame(education, socio_economic, IQ)

# Define a function for cross-validation
cv.bn <- function(data, indices) {
  train_data <- data[indices, ]
  test_data <- data[-indices, ]
  
  # Structure learning on the training data
  bn.structure <- hc(train_data,  score = "bic")
  
  # Extract parents of IQ node (predictors)
  predictors <- names(unlist(parents(bn.structure, "IQ")))
  
  if (length(predictors) == 0) {
    return(NA)  # Return NA if no predictors
  }
  
  # Fit linear regression model
  fit <- lm(IQ ~ ., data = train_data[, c(predictors, "IQ")])
  
  # Predict IQ and calculate R^2
  predictions <- predict(fit, newdata = test_data)
  return(cor(predictions, test_data$IQ)^2)
}

# Perform cross-validation
set.seed(123)
r2_values <- boot(data, cv.bn, R=10)
mean_r2 <- mean(r2_values$t, na.rm = TRUE)

# Print the average R^2 value
print(mean_r2)
#................................................................................................................
library(bnlearn)
library(dplyr)
library(tidyr)

# Define the levels for each variable
# Note: Adjust the levels according to your actual data
levels_list <- list(
  Gender = 1:2,
  KMSS_1 = 1:6,
  TEQ_3 = 0:4,  # Example levels
  TEQ_CON_14 = 0:4,
  TEQ_1 = 0:4
  # ... include all other variables with their respective levels
)

# Generate all combinations
all_combinations <- expand.grid(levels_list)

# Initialize variables for the result
max_probability <- -1
best_combination <- NULL

# Iterate over each combination
for (i in 1:nrow(all_combinations)) {
  # Set the current combination as evidence
  evidence <- as.list(all_combinations[i, ])
  
  # Convert all evidence values to characters
  evidence <- lapply(evidence, as.character)
  
  # Perform the conditional probability query
  probability <- cpquery(fitted, (OASIS_2 == "4"), evidence, method = "lw")
  
  # Check if probability is not NA and greater than max_probability
  if (!is.na(probability) && probability > max_probability) {
    max_probability <- probability
    best_combination <- evidence
  }
}

# Print the best combination and its probability
print(best_combination)
print(max_probability)


