




#### LOAD PACKAGES ####

library(dplyr)
library(ggplot2)
library(car)



#### IMPORT DATA ####


data_1 <- read.csv(
  "D:\\COURSE PAID\\R Batch Naim Vai\\Portfolio project\\Dataset\\diabetes - diabetes.csv"
)



#### CHECK DATA ####


str(data_1)

summary(data_1)

head(data_1)



#### CONVERT VARIABLES ####


data_1$Diabetes <- factor(
  
  data_1$Diabetes,
  
  levels = c("No","Yes")
  
)




#### ONE SAMPLE T-Test ####


# Research question : Is Average BMI significantly differ from 30?





t.test(
  data_1$BMI,
  mu = 30
)


 # t(767) = 7.004, 32(31.44-32.55), p-value= 5.447e-12









#### Independent sample T-test ####



# Is BMI Significantly diferent between diabetic(Yes vs No)



t.test( BMI ~ Diabetes,
        data = data_1)







#### Paired- T Test ####


# Does glucose level significantly change

# Have to create practice before-after data

set.seed(123)


data_1$Glucose_before <-
  data_1$Glucose + rnorm(
    nrow(data_1),
    mean = 10,
    sd= 5
  )



data_1$Glucose_after <-
  data_1$Glucose









t.test(
  data_1$Glucose_before,
  data_1$Glucose_after,
  paired = T
)










#### Chi- sqaure test ####


data_1$BMI_group <- cut(
  data_1$BMI,
  breaks = c(
    0,
    25,
    30,
    100
  ),
  labels = c(
    "Normal",
    "Overweight",
    "Obese"
  )
)


table(
  data_1$BMI_group,
  data_1$Diabetes
)








chisq.test(
  data_1$BMI_group,
  data_1$Diabetes
)








#### ONE-WAY ANOVA ####



anova_model<-aov(
  Glucose ~ BMI_group,
  data = data_1
)


summary(anova_model)





#### Post-Hoc Test ####




TukeyHSD(anova_model)




#### Multiple Linear Regression ####



linear_model <-lm(
  Glucose ~
    Age +
    BMI +
    BloodPressure +
    Insulin,
  data = data_1
)




summary(linear_model)






#### Multicollinearity ####



vif_values <-vif(
  linear_model
)



vif_values



# VF >5/10








 #### Logistic Regression ####



logistic_model <- glm(
  Diabetes ~
    Age +
    BMI +
    Glucose +
    BloodPressure +
    Pregnancies,
  data = data_1,
  family = binomial()
)






summary(logistic_model)







#### ODDS and CI ####




exp(
  cbind(
    OR = coef(logistic_model),
    confint(logistic_model)
  )
)






































































































































































































