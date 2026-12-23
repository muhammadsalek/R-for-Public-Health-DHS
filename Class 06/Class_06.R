



#### 1. INSTALL AND LOAD REQUIRED PACKAGES ####

packages <- c(
  "dplyr",
  "tidyr",
  "ggplot2",
  "car",
  "MASS",
  "nnet",
  "ordinal",
  "survival",
  "lme4",
  "geepack",
  "gtsummary",
  "flextable",
  "officer",
  "broom",
  "performance",
  "pROC"
)

new_packages <- packages[
  !packages %in% installed.packages()[, "Package"]
]

if (length(new_packages) > 0) {
  install.packages(new_packages)
}

invisible(
  lapply(packages, library, character.only = TRUE)
)


#### 2. IMPORT DATA ####

data_1 <- read.csv(file.choose())

# Alternative:
# data_1 <- read.csv("D:/Your_Folder/diabetes.csv")



#### Initial Exploration ####


dim(data_1) # row * column
View(data_1)

str(data_1)


summary(data_1)


### Missing values before cleaning ####


missing_before <- colMeans(is.na(data_1))* 100

missing_before


# Number of missing observations
colSums(is.na(data_1))


# Duplicate obervations 

sum(duplicated(data_1))




#### Data Cleaning and Variable Recoding ####

# Preserve orginal dataset



data_orginal <- data_1

# Convert outcome into factor
 data_1$Diabetes <-factor(
   data_1$Diabetes,
   levels = c("No", "Yes")
 )

str(data_orginal)




# Check zero values before recoding

zero_variables <- c(
  "Glucose",
  "BloodPressure",
  "SkinThickness",
  "Insulin",
  "BMI"
)


zero_counts <- sapply(
  data_1[zero_variables],
  function(x) sum (x==0, na.rm = TRUE)
)

zero_counts



# treated as missing/invalid measurements
# Verify this coding against the data set documentation.

for (v in zero_variables) {
  data_1[[v]][data_1[[v]] == 0] <- NA
}




# BMI Categories

#dataset_Name$new_ variable_name<- cut()


data_1$BMI_group <- cut(
  data_1$BMI,
  breaks = c(-Inf, 18.5,25,30,Inf),
  labels = c(
    "Underweight",
    "Normal",
    "Overweight",
    "Obese"
  ),
  right = TRUE
)

data_1$BMI_group <- factor(
  data_1$BMI_group,
  levels = c(
    "Underweight",
    "Normal",
    "Overweight",
    "Obese"
  )
)


# Age categories

data_1$Age_group <- cut(
  data_1$Age,
  breaks = c(20,30,40,50,Inf),
  labels = c(
    "21-29",
    "30-39",
    "40-49",
    "50+"
  ),
  right= FALSE
)





#### Missing Values Comparison ####


all_variables <- union(
  names(missing_before),
  names(missing_after)
)


missing_comparison <- data.frame(
  Variable = all_variables,
  Before_Cleaning = as.numeric(
    missing_before[all_variables]
  ),
  After_Cleaning = as.numeric(
    missing_after[all_variables]
  )
)

missing_comparison


summary(data_1)
str(data_1)


#### Analysis part 01: Descriptive(EDA) ####

# Overall descriptive statistics

descriptive_stats <- data_1 %>% 
  dplyr :: summarise(
    N= dplyr::n(),
    Mean_Age = mean(Age, na.rm = TRUE),
    SD_Age = sd(Age, na.rm = T),
    Mean_BMI = mean(BMI, na.rm = T),
    Mean_Glucose = mean (Glucose, na.rm =T),
    SD_Glucose = sd(Glucose, na.rm = T)
  )
descriptive_stats

# mean, SD = numerical,,,
# Categorical = Frequency distribution

# Frequency distribution

table(data_1$Diabetes)

prop.table(table(data_1$Diabetes)) * 100


table(data_1$BMI_group)




#### Publication-Ready descriptive table ####

table_1 <- data_1 %>% 
  dplyr::select(
    Diabetes,
    Age,
    Age_group,
    BMI,
    BMI_group,
    Glucose,
    BloodPressure,
    Insulin,
    Pregnancies
  ) %>% 
  gtsummary::tbl_summary(
    by = Diabetes,
    statistic = list(
      gtsummary::all_continuous() ~ "{mean} ({sd})",
      gtsummary::all_categorical()~ "{n} ({p}%)"
    ),
    digits = gtsummary::all_continuous() ~ 2,
    missing = "ifany"
  ) %>% 
  gtsummary::add_overall() %>% 
  gtsummary::add_p() %>% 
  gtsummary::bold_labels()

  table_1



 

# Scatter Plot
  
ggplot2:: ggplot(
  data_1,
  ggplot2:: aes(
    x= Age,
    y= Glucose,
    Color = Diabetes
  )
) +
  ggplot2:: geom_point(alpha= 0.6) +
  ggplot2::geom_smooth(
    method = "lm",
    se = TRUE
  ) +
  ggplot2::theme_minimal()
  





# Self-Practice : Boxplot, Hostogram

#### Analysis Part 02: Statistical Testing (Parametric Test) ####

#### One Sample T-Test ####

# Research question : 
# Is the average BMI significantly different from 30

one_sample_test <-t.test(data_1$BMI, mu=30)

one_sample_test



####Independent Sample T-Test ####



# Research question:
# Does mean BMI differ by diabetes status
#Null Hypothesis: No difference between BMI and Diabetes status
independent_test <- t.test(
  BMI ~ Diabetes,
  data= data_1
)

independent_test


#### Paired T-Test ####

set.seed(123)

data_1$Glucose_before <-
  data_1$Glucose +rnorm(
    nrow(data_1),
    mean = 10,
    sd = 5
  )

data_1$Glucose_after <-
  data_1$Glucose



# Research Question:
# Rule : t.test(dataset$var1, dataset$var2)


t.test(data_1$Glucose_before, data_1$Glucose_after)


#### Chi-Square Test ####
# RQ: Is BMI category significantly associated with Diabetes Status

chi_table <-table(data_1$BMI_group, data_1$Diabetes)

chi_result <-chisq.test(chi_table)
chi_result
###  Fisher's Extact Test Check expected cell frequencies####
# Are too small for the chi-square approximation


chi_result$expected

if(any(chi_result$expected <5)) {
  fisher.test(chi_table)
}



#### One-Way ANOVA ####

#Research Question : 
# Does the mean glucose  differ across BMI categories 



anova_model <- aov(Glucose~ BMI_group, data = data_1)

summary(anova_model)




#### Post-hoc comparison ####

TukeyHSD(anova_model)



#### Model Diagnostics ####


par(mfrow=c(2,2))

plot(anova_model)
par(mfrow = c(1,1))




#### Ancova Model ####

# RQ: Does the mean glucose  differ across BMI categories 
# After adjusting Age



# Test Homogeneity of regression slopes

ancova_interaction <- lm(
  Glucose ~ BMI_group*Age,
  data= data_1
)

ancova_interaction



ancova_main <- lm(
  Glucose ~ BMI_group + Age,
  data= data_1
)


ancova_main


anova(ancova_main, ancova_interaction)

# ancova model

ancova_model <- lm(
  Glucose ~ BMI_group + Age,
  data = data_1
)



anova(ancova_model)
summary(ancova_model)




# Publication Ready table


ancova_table <- gtsummary::tbl_regression(
  ancova_model,
  conf.level = 0.95
) %>% 
  gtsummary:: bold_labels () %>% 
  gtsummary:: modify_caption(
    "ANCOVA Results"
  )

ancova_table



# Diagnostics

performance::check_model(ancova_model)


#### Analysis Part 03: Statistical Modeling(Regression) ####

#### Multiple Linear regression ####
# RQ: Which variables are assocaited with glucose levels?

linear_model <-lm(
  Glucose ~
    Age +
    BMI +
    Insulin +
    BloodPressure +
    Pregnancies,
  data = data_1
)

summary(linear_model)


# 95% CI
confint(linear_model)


# Multicollinearity ( 10/5)

car::vif(linear_model)


# Diagnostics

par(mfrow = c(2,2))
plot(linear_model)


par(mfrow = c(1,1))



#### Publication Ready Regression Table ####


linear_table <- gtsummary::tbl_regression(
  linear_model,
  conf.level = 0.95
) %>% 
  gtsummary::bold_labels() %>% 
  gtsummary:: modify_caption(
    "Multiple Linear Regression Results"
  )

linear_table



#### Binary Logistic Regression ####

# RQ: Which Factors are associated with with diabetes status

logistic_model <-glm(
  Diabetes ~
    Age+
    BMI+
    Glucose +
    BloodPressure +
    Pregnancies,
  data = data_1,
  family = binomial(link="logit")
)


summary(logistic_model)



# Odds Ratios

OR<-exp(
  coef(logistic_model)
)


# 95% Confidence intervals
OR_CI <- exp(
  confint.default(logistic_model)
)


# Regression Results

logistic_results <- data.frame(
  Variable = names(OR),
  OR = OR,
  Lower_CI = OR_CI[, 1],
  Upper_CI = OR_CI[, 2],
  P_value = coef(
    summary(logistic_model)
  )[,4]
)

logistic_results



#### Publication Reday Logistic Regression Tables ####

logistic_table <- gtsummary::tbl_regression(
  logistic_model,
  exponentiate = TRUE,
  conf.level = 0.95
) %>% 
  gtsummary::bold_labels() %>% 
  gtsummary::modify_caption(
    "Binary Logistic Regression Results"
  )
logistic_table


#### Logistic Regression Diagnostics ####

# Multicollinearity

car::vif(logistic_model)

# Model Diagnostics
performance::check_model(logistic_model)

predicted_probability <- predict(
  logistic_model,
  type ="response"
)



# ROC curve

roc_model <- pROC::roc(
  response = data_1$Diabetes[
    as.integer(rownames(model.frame(logistic_model)))
  ],
  predictor = predicted_probability,
  levels = c("No", "Yes")
)

plot(
  roc_model,
  main = "ROC Curve - Logistic Regression"
)


# Area Under the curve

pROC::auc(roc_model)



# Classification table at 0.5 threshold
predicted_class <- ifelse(
  predicted_probability>=0.5,
  "Yes",
  "No"
)

table(
  Actual = model.response(
    model.frame(logistic_model)
  ),
  Predicted = predicted_class
)





















































































































































































