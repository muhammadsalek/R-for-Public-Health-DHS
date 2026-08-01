



#install.packages("tidyverse")

 #library(tidyverse)


# tidyverse, dplyr,tidyr




#### INSTALL ALL REQUIRED PACKAGES (if not installed) ####


packages_needed <- c("haven", "dplyr", "tidyr", "ggplot2", "corrplot", "summarytools")

for(pkg in packages_needed) {
  if(!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}





#### Introduction####

#### Md Salek Miah ####
#### BSc in Statistics, Shahjalal University of Science and Technology, Sylhet-3114, Bangladesh  ####




#### CLASS 1: INTRODUCTION TO R #### 



#### - WHAT IS R? #### 

#### R is a programming language for statistical computing ####
#### R is free and open-source ####
#### R has thousands of packages for different analyses ####



####- INSTALLATION CHECK #### 

#### Check R version ####
version


#### Check working directory ####
getwd()


getwd()

#setwd("E:\\f drives\\Youtube\\Plylists 2\\BDHS data\\BDHR81DT\\BDHR81FL.DCT")


#### Set working directory (change path as needed) ####
#### setwd("C:/Your/Project/Folder")
#### Create a new project: File > New Project > New Directory > New Project ####


####   BASIC SYNTAX #### 



#### Arithmetic operations ####
2 + 3          #### Addition ####
5 * 10         #### Multiplication ####
20 / 4         #### Division ####
2 ^ 5          #### Exponent (2 to the power 5) #### (shift+6=^)
10 %% 3        #### Modulus (remainder: 10 divided by 3) ####




#### More examples ####
10 + 5
100 - 30
4 * 8
81 / 9
3 ^ 4
15 %% 4





#### - ASSIGNMENT OPERATOR #### 


  # assigning some values we used this <- (vector operator)

#### Variable assignment ####
x <- 10        #### Using <- (recommended) ####


# variable name<- value

y = 20         #### Using = (also works) ####



#### Perform calculation ####
z <- x + y     #### Add x and y, store in z ####
z  #(ctrl+enter)


#### Display result ####
z              #### Print value of z ####
#### More examples ####
a <- 15
b <- 3
c <- a * b
c


#### Update variables ####
x <- 25
y <- 10
result <- x - y
result





#### PM - DATA TYPES #### 

#### Numeric (numbers) ####


 # bangladesh (character), age =10,20,25,30 = numerial data



num <- 10


print(num)
class(num)     #### Check data type ####





#### Character (text) ####

char <- "Bangladesh" # double quotation
print(char)
class(char)





#### Logical (TRUE/FALSE) ####
logical <- TRUE
print(logical)
class(logical)





#### More examples ####
age <- 25                   #### Numeric ####
name <- "Rahim"             #### Character ####
is_student <- FALSE         #### Logical ####
class(age)
class(name)
class(is_student)






#### Check multiple data types ####
#### Numeric: 10, 20.5, -3 ####
#### Character: "Bangladesh", 'Dhaka', "123" ####
#### Logical: TRUE, FALSE ####


####  - LOGICAL OPERATORS #### 

#### Comparison operators ####



10 > 5         #### Greater than ####
10 == 5        #### Equal to ####
10 != 5        #### Not equal to ####
10 >= 5        #### Greater than or equal to ####
10 <= 5        #### Less than or equal to ####




#### More comparisons ####

15 > 10 # TRUE


15 == 15 # TRUE
15 != 20 # T

20 >= 20  # T
5 <= 3 # false




#### Logical operators ####

(10 > 5) & (8 > 4)      #### AND operator (both conditions TRUE) ####
(10 > 20) | (8 > 4)     #### OR operator (at least one condition TRUE) ####
#### More logical examples ####

(5 > 3) & (2 < 4)       #### TRUE & TRUE = TRUE ####
(5 > 10) & (2 < 4)      #### FALSE & TRUE = FALSE ####
(5 > 10) | (2 < 4)      #### FALSE | TRUE = TRUE ####
(5 > 10) | (2 > 4)      #### FALSE | FALSE = FALSE ####




#### - FUNCTIONS #### 

#### Basic statistical functions ####


# c used for creating vector C(a,b,c,d,e)

mean(c(10, 20, 30))      #### Calculate mean ####


sum(c(10, 20, 30))       #### Calculate sum ####
min(c(10, 20, 30))       #### Find minimum value ####
max(c(10, 20, 30))       #### Find maximum value ####
length(c(10, 20, 30))    #### Count number of elements ####



#### Mathematical functions ####
sqrt(25)                 #### Square root ####
round(3.456, 2)          #### Round to 2 decimal places ####
round(3.456, 1)          #### Round to 1 decimal place ####


#### More examples ####
numbers <- c(5, 15, 25, 35, 45)   #### Create a vector ####
mean(numbers)
sum(numbers)
min(numbers)
max(numbers)
length(numbers)
sqrt(numbers)            #### Square root for each element ####





#### HOMEWORK  #### 


#### Question 1: Create three variables ####
name <- "Your Name"
age <- 25
country <- "Bangladesh"

#### Display variables ####
name
age
country
class(name)
class(age)
class(country)



#### Question 2: Calculate ####
25 + 50
120 / 8
8 ^ 2
#### Question 3: Find statistics for c(10,20,30,40,50) ####
data <- c(10, 20, 30, 40, 50)
mean(data)
sum(data)
min(data)
max(data)





#### END OF CLASS 1 #### 

#### Useful shortcuts in RStudio: ####
#### Ctrl + Enter : Run current line ####
#### Ctrl + Shift + Enter : Run all code ####
#### Ctrl + L : Clear console ####
#### Ctrl + Shift + C : Comment/Uncomment code ####
#### Tab : Auto-complete ####
#### Alt + - : Insert assignment operator (<-) ####
#### Useful functions: ####
#### ls() : List all variables ####
#### rm(x) : Remove variable x ####
#### rm(list = ls()) : Remove all variables ####
#### help() or ? : Get help for a function ####
#### Examples: ####
ls()                    #### List all variables ####
rm(age)                 #### Remove age variable ####
ls()                    #### Check again ####
help(mean)              #### Help for mean function ####
?sum                    #### Help for sum function ####







#### IMPORT DATA ####


install.packages(c(
  "haven", "tidyverse", "survey", "labelled",
  "gtsummary", "broom", "gt", "ggplot2",
  "officer", "flextable", "janitor"
))









library(haven)

#### Set file path ####

file_path <- "E:/f drives/R programming Structors/Data/Data/BDIR81FL.DTA"




#### Read the DTA file ####

bd_data <- read_dta(file_path)



#### BASIC EXPLORATION ####

#### Basic info ####

print(paste("Rows:", nrow(bd_data)))
print(paste("Columns:", ncol(bd_data)))
print("Column names:")
print(names(bd_data))



#### Data structure ####

str(bd_data)

#### Summary statistics ####

summary(bd_data)

#### Check missing values ####

colSums(is.na(bd_data))





#### LOAD REQUIRED PACKAGES ####

install.packages(
  c(
    "haven",
    "tidyverse",
    "survey",
    "labelled",
    "gtsummary",
    "broom",
    "gt",
    "ggplot2",
    "officer",
    "flextable"
  ),
  dependencies = TRUE
)


library(haven)
library(tidyverse)
library(survey)
library(labelled)
library(gtsummary)
library(broom)
library(gt)
library(ggplot2)
library(officer)
library(flextable)

#### IMPORT DATA ####
# Import data (replace with your actual file path)
#dhs_data <- read_dta("raw_data/BDIR7BDT.DTA")

#### SAMPLING WEIGHT ####
# Since survey follows stratified sampling we need to apply survey weight, 
# primary sampling unit (V021), and sampling strata (V022).
# We need to create Weight variable first, following this formula:

# Create weight variable (divide by 1,000,000 as per documentation)

dhs_data<-bd_data



View(dhs_data)

dhs_data <- dhs_data %>% # Shift+ctl_M
  mutate(WGT = v005 / 1000000) # mutate 



 # debugging




# Label the weight variable
var_label(dhs_data$WGT) <- "Survey Weight"

# $ sign used for accesing variable from whole dataset




#### SURVEY DESIGN ####
# Set up survey design
dhs_design <- svydesign(
  id = ~v021,        # Primary Sampling Unit (PSU)
  strata = ~v022,    # Sampling Strata
  weights = ~WGT,    # Survey Weight
  data = dhs_data,
  nest = TRUE        # For PSU nesting within strata
)

# Check survey design
#summary(dhs_design)





# Weighted frequency
svytable(~v020, dhs_design)

# Describe and codebook equivalent
glimpse(dhs_data$v020)
table(dhs_data$v020, useNA = "ifany")
summary(dhs_data$v020)







 # To identify key risk factors of depression and anxiety in Bangladesh


# Outcome variable: Depression and anxiety

#### OUTCOME: DEPRESSION AND ANXIETY ####

#### Create Depression and Anxiety Variables ####

# >= 10 (depression yes)
#!is.na(data)


# for many category we used case_when


 #dhs_data < - dhs_data %>%
  


dhs_data <- dhs_data %>%
  mutate(
    # Depression: PHQ-9 score
    depression_cat = case_when(
      !is.na(mth22) & mth22 >= 10 & mth22 <= 27 ~ "Yes",
      !is.na(mth22) & mth22 < 10               ~ "No",
      TRUE                                     ~ NA_character_
    ),
    
    # Anxiety: GAD-7 score
    anxiety_cat = case_when(
      !is.na(mth24) & mth24 >= 10 & mth24 <= 21 ~ "Yes",
      !is.na(mth24) & mth24 < 10                ~ "No",
      TRUE                                      ~ NA_character_
    )
  ) %>%
  mutate(
    depression_cat = factor(depression_cat, levels = c("No", "Yes")),
    anxiety_cat    = factor(anxiety_cat, levels = c("No", "Yes"))
  )





#### Variable Labels ####


var_label(dhs_data$depression_cat) <- "Depression (PHQ-9 ≥10)"
var_label(dhs_data$anxiety_cat)    <- "Anxiety (GAD-7 ≥10)"

#### Check Levels ####

levels(dhs_data$depression_cat)
levels(dhs_data$anxiety_cat)

#### Tabulate ####

table(dhs_data$depression_cat, useNA = "ifany")
table(dhs_data$anxiety_cat, useNA = "ifany")







#### Keep complete cases for both depression and anxiety ####
dhs_data <- dhs_data %>%
  filter(!is.na(depression_cat) & !is.na(anxiety_cat))


# Verify sample size
nrow(dhs_data)




# Check distributions
table(dhs_data$depression_cat)
table(dhs_data$anxiety_cat)




levels(dhs_data$depression_cat)
levels(dhs_data$anxiety_cat)




#### CONFOUNDERS: INDIVIDUAL-LEVEL SOCIODEMOGRAPHIC ####



# reproductive aged 15-49 (LMICs)

# Age Group recoding
dhs_data <- dhs_data %>%
  mutate(
    women_age = case_when(
      v012 >= 15 & v012 <= 19 ~ 1,
      v012 >= 20 & v012 <= 24 ~ 2,
      v012 >= 25 & v012 <= 29 ~ 3,
      v012 >= 30 & v012 <= 34 ~ 4,
      v012 >= 35 & v012 <= 39 ~ 5,
      v012 >= 40 & v012 <= 44 ~ 6,
      v012 >= 45 & v012 <= 49 ~ 7,
      TRUE ~ NA_real_
    )
  )

# Label age groups
dhs_data <- dhs_data %>%
  mutate(
    women_age = labelled(
      women_age,
      c("15–19" = 1, "20–24" = 2, "25–29" = 3, 
        "30–34" = 4, "35–39" = 5, "40–44" = 6, "45–49" = 7)
    )
  )
var_label(dhs_data$women_age) <- "Age group of women"

# Tabulate age
table(dhs_data$women_age, useNA = "ifany")

val_labels(dhs_data$women_age)







# Woman's Education
dhs_data <- dhs_data %>%
  mutate(
    education_woman = case_when(
      v106 <= 1 ~ 0,           # No/Primary
      v106 == 2 ~ 1,           # Secondary Incomplete
      v106 >= 3 ~ 2,           # Secondary+
      TRUE ~ NA_real_
    )
  )

# Label education
dhs_data <- dhs_data %>%
  mutate(
    education_woman = labelled(
      education_woman,
      c("No/Primary" = 0, "Secondary Incomplete" = 1, "Secondary+" = 2)
    )
  )
var_label(dhs_data$education_woman) <- "Woman's education level"

table(dhs_data$education_woman, useNA = "ifany")

# Marital Status (v501)
table(dhs_data$v501, useNA = "ifany")

# Number of Living Children
dhs_data <- dhs_data %>%
  mutate(
    num_children = case_when(
      v218 == 0 ~ 0,                    # None
      v218 %in% c(1, 2) ~ 1,            # 1–2
      v218 >= 3 & !is.na(v218) ~ 2,     # 3+
      TRUE ~ NA_real_
    )
  )

# Label children categories
dhs_data <- dhs_data %>%
  mutate(
    num_children = labelled(
      num_children,
      c("None" = 0, "1–2" = 1, "3+" = 2)
    )
  )
var_label(dhs_data$num_children) <- "Number of living children"

table(dhs_data$num_children, useNA = "ifany")

# Currently pregnant (v213)
dhs_data <- dhs_data %>%
  mutate(
    currently_pregnant = case_when(
      v213 == 0 ~ 0,    # No or unsure
      v213 == 1 ~ 1,    # Yes
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    currently_pregnant = labelled(
      currently_pregnant,
      c("No or unsure" = 0, "Yes" = 1)
    )
  )
var_label(dhs_data$currently_pregnant) <- "Currently pregnant status"

table(dhs_data$currently_pregnant, useNA = "ifany")

# Residing with husband/partner (v504)
dhs_data <- dhs_data %>%
  mutate(
    residing_status = case_when(
      v504 == 1 ~ 1,                      # Residing with husband/partner
      v504 %in% c(2, 3) ~ 0,              # Not residing with husband/partner
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    residing_status = labelled(
      residing_status,
      c("Not residing with husband/partner" = 0, 
        "Residing with husband/partner" = 1)
    )
  )
var_label(dhs_data$residing_status) <- "Current residence status with husband/partner"

table(dhs_data$residing_status, useNA = "ifany")

# Currently abstaining (v406)
dhs_data <- dhs_data %>%
  mutate(
    currently_abstaining = case_when(
      v406 == 1 ~ 1,
      v406 == 0 ~ 0,
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    currently_abstaining = labelled(
      currently_abstaining,
      c("No" = 0, "Yes" = 1)
    )
  )
var_label(dhs_data$currently_abstaining) <- "Currently abstaining from sexual intercourse"

table(dhs_data$currently_abstaining, useNA = "ifany")

# Number of marital unions (v503)
dhs_data <- dhs_data %>%
  mutate(
    number_of_unions = case_when(
      v503 == 1 ~ 0,      # Once
      v503 > 1 ~ 1,       # More than once
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    number_of_unions = labelled(
      number_of_unions,
      c("Once" = 0, "More than once" = 1)
    )
  )
var_label(dhs_data$number_of_unions) <- "Number of marital unions"

table(dhs_data$number_of_unions, useNA = "ifany")

# Pregnancy losses (v245)
dhs_data <- dhs_data %>%
  mutate(
    preg_loss_cat = case_when(
      v245 == 0 ~ 0,          # None
      v245 == 1 ~ 1,          # One loss
      v245 >= 2 ~ 2,          # Two or more losses
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    preg_loss_cat = labelled(
      preg_loss_cat,
      c("None" = 0, "One loss" = 1, "Two or more losses" = 2)
    )
  )
var_label(dhs_data$preg_loss_cat) <- "Pregnancy losses"

table(dhs_data$preg_loss_cat, useNA = "ifany")

# Menstruated in last six weeks (v216)
dhs_data <- dhs_data %>%
  mutate(
    menstruated_last6wks = case_when(
      v216 == 1 ~ 1,    # Yes
      v216 == 0 ~ 0,    # No
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    menstruated_last6wks = labelled(
      menstruated_last6wks,
      c("No" = 0, "Yes" = 1)
    )
  )
var_label(dhs_data$menstruated_last6wks) <- "Menstruated in last six weeks"

table(dhs_data$menstruated_last6wks, useNA = "ifany")

# Has health card (s1115a)
dhs_data <- dhs_data %>%
  mutate(
    has_health_card = case_when(
      s1115a == 1 ~ 1,
      s1115a == 0 ~ 0,
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    has_health_card = labelled(
      has_health_card,
      c("No" = 0, "Yes" = 1)
    )
  )
var_label(dhs_data$has_health_card) <- "Possesses a free/subsidized health care services card"

table(dhs_data$has_health_card, useNA = "ifany")

# Pressure to get pregnant (v636)
dhs_data <- dhs_data %>%
  rename(pressure_to_pregnant = v636)

table(dhs_data$pressure_to_pregnant, useNA = "ifany")

# House ownership (v745a)
dhs_data <- dhs_data %>%
  mutate(
    hh_own_house = case_when(
      v745a == 0 ~ 0,                    # Does not own
      v745a %in% c(1, 2, 3, 4, 5) ~ 1,   # Owns
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    hh_own_house = labelled(
      hh_own_house,
      c("Does not own" = 0, "Owns" = 1)
    )
  )
var_label(dhs_data$hh_own_house) <- "Household owns house"

table(dhs_data$hh_own_house, useNA = "ifany")




table(dhs_data$v743a)
levels(dhs_data$v743a)


val_labels(dhs_data$v743a)


#### Decision-Making Autonomy Index ####

dhs_data <- dhs_data %>%
  mutate(
    dma_health   = ifelse(v743a %in% c(1, 2), 1, 0),   # respondent alone or jointly
    dma_purchase = ifelse(v743b %in% c(1, 2), 1, 0),
    dma_money    = ifelse(v743f %in% c(1, 2), 1, 0),
    dma_visit    = ifelse(v743d %in% c(1, 2), 1, 0),
    dma_fp       = ifelse(v632 %in% c(1, 3), 1, 0)     # respondent or joint decision
  )




#### Composite Decision-Making Autonomy Score ####

dhs_data <- dhs_data %>%
  mutate(
    decision_making_autonomy_score =
      dma_health + dma_purchase + dma_money + dma_visit + dma_fp
  )

#### Decision-Making Autonomy Level (Binary) ####

dhs_data <- dhs_data %>%
  mutate(
    decision_making_autonomy = case_when(
      decision_making_autonomy_score <= 2 ~ 0,  # Low autonomy
      decision_making_autonomy_score >= 3 ~ 1,  # High autonomy
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    decision_making_autonomy = labelled(
      decision_making_autonomy,
      c("Low decision-making autonomy" = 0,
        "High decision-making autonomy" = 1)
    )
  )

#### Variable Label ####

var_label(dhs_data$decision_making_autonomy) <-
  "Women's decision-making autonomy"

#### Frequency Table ####

table(dhs_data$decision_making_autonomy, useNA = "ifany")



levels(dhs_data$decision_making_autonomy) # NULL


library(labelled)

val_labels(dhs_data$decision_making_autonomy)



# Husband's fertility preference (v621)
dhs_data <- dhs_data %>%
  mutate(
    husb_pref_more_same = case_when(
      v621 %in% c(1, 2) ~ 1,    # Same or more
      v621 == 3 ~ 0,            # Fewer
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    husb_pref_more_same = labelled(
      husb_pref_more_same,
      c("Husband wants fewer" = 0, "Same or more" = 1)
    )
  )
var_label(dhs_data$husb_pref_more_same) <- "Husband's fertility preference"

table(dhs_data$husb_pref_more_same, useNA = "ifany")

# Contraception decision maker (v632)
dhs_data <- dhs_data %>%
  rename(contracept_decision = v632)

table(dhs_data$contracept_decision, useNA = "ifany")





library(labelled)

val_labels(dhs_data$contracept_decision)


#### INTIMATE PARTNER VIOLENCE (IPV) ####




# Recode "don't know" (2) to missing for IPV justification questions
ipv_vars <- c("v744a", "v744b", "v744c", "v744d", "v744e")

for (var in ipv_vars) {
  dhs_data[[var]] <- ifelse(dhs_data[[var]] == 2, NA, dhs_data[[var]])
}

# IPV justification binary variable
dhs_data <- dhs_data %>%
  mutate(
    ipv_justified = case_when(
      v744a == 1 | v744b == 1 | v744c == 1 | v744d == 1 | v744e == 1 ~ 1,
      v744a == 0 & v744b == 0 & v744c == 0 & v744d == 0 & v744e == 0 ~ 0,
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    ipv_justified = labelled(
      ipv_justified,
      c("Does not justify IPV" = 0, "Justifies IPV" = 1)
    )
  )
var_label(dhs_data$ipv_justified) <- "Justification of intimate partner violence"

table(dhs_data$ipv_justified, useNA = "ifany")






#### OTHER CONFOUNDERS ####

# Place of residence/area (v025)
dhs_data <- dhs_data %>%
  rename(area = v025) %>%
  mutate(
    area = labelled(area, c("Urban" = 1, "Rural" = 2))
  )
var_label(dhs_data$area) <- "Place of residence"

table(dhs_data$area, useNA = "ifany")

# Division (v024)
dhs_data <- dhs_data %>%
  rename(hh_division = v024)

table(dhs_data$hh_division, useNA = "ifany")

# Religion (v130)
dhs_data <- dhs_data %>%
  rename(religion = v130)

table(dhs_data$religion, useNA = "ifany")

# Household wealth index (v190)
dhs_data <- dhs_data %>%
  rename(hh_wealth = v190)

var_label(dhs_data$hh_wealth) <- "Household Wealth Index"
table(dhs_data$hh_wealth, useNA = "ifany")

# Household size (v136)
dhs_data <- dhs_data %>%
  mutate(
    hh_size_cat = case_when(
      v136 <= 5 ~ 1,
      v136 > 5 ~ 0,
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    hh_size_cat = labelled(
      hh_size_cat,
      c(">5" = 0, "<=5" = 1)
    )
  )
var_label(dhs_data$hh_size_cat) <- "Categories of household size"

table(dhs_data$hh_size_cat, useNA = "ifany")

# Sex of household head (v151)
dhs_data <- dhs_data %>%
  rename(hh_head_sex = v151)

table(dhs_data$hh_head_sex, useNA = "ifany")

# Currently working (v714)
dhs_data <- dhs_data %>%
  rename(currently_working = v714)

table(dhs_data$currently_working, useNA = "ifany")

# Father's education (s115_1)
dhs_data <- dhs_data %>%
  rename(father_edu = s115_1)

table(dhs_data$father_edu, useNA = "ifany")

#### HEALTH CARE VARIABLES ####

# Access to healthcare: distance (v467d)
dhs_data <- dhs_data %>%
  rename(hh_healthcare_dist = v467d)

table(dhs_data$hh_healthcare_dist, useNA = "ifany")

# Health card (s1115a) - already created as has_health_card above

#### HOUSEHOLD MEDIA ####

# Rename media variables
dhs_data <- dhs_data %>%
  rename(
    hh_radio = v120,
    hh_tv = v121,
    hh_newspaper = v157,
    hh_mobile = v169a
  )

# Create combined media variable
dhs_data <- dhs_data %>%
  mutate(
    hh_media = case_when(
      hh_radio == 1 | hh_tv == 1 | hh_newspaper > 0 | hh_mobile == 1 ~ 1,
      TRUE ~ 0
    )
  ) %>%
  mutate(
    hh_media = labelled(
      hh_media,
      c("No media" = 0, "Has media" = 1)
    )
  )
var_label(dhs_data$hh_media) <- "Household has any media"

table(dhs_data$hh_media, useNA = "ifany")

# Internet use (v171a)
dhs_data <- dhs_data %>%
  mutate(
    internet_use = case_when(
      v171a %in% c(0, 2) ~ 0,    # No or not in last 12 months
      v171a == 1 ~ 1,            # Yes, in last 12 months
      TRUE ~ NA_real_
    )
  ) %>%
  mutate(
    internet_use = labelled(
      internet_use,
      c("No internet use" = 0, "Internet use in last 12 months" = 1)
    )
  )
var_label(dhs_data$internet_use) <- "Internet use (binary)"

table(dhs_data$internet_use, useNA = "ifany")

#### HOUSEHOLD ASSETS ####

# Rename asset variables
dhs_data <- dhs_data %>%
  rename(
    hh_refrigerator = v122,
    hh_bicycle = v123,
    hh_motorcycle = v124,
    hh_car = v125
  )

# Create single household asset variable (binary)
dhs_data <- dhs_data %>%
  mutate(
    hh_assets = case_when(
      hh_refrigerator == 1 | hh_bicycle == 1 | 
        hh_motorcycle == 1 | hh_car == 1 ~ 1,
      TRUE ~ 0
    )
  ) %>%
  mutate(
    hh_assets = labelled(
      hh_assets,
      c("No" = 0, "Yes" = 1)
    )
  )
var_label(dhs_data$hh_assets) <- "Household owns any major asset"

table(dhs_data$hh_assets, useNA = "ifany")

#### HOUSEHOLD MATERIALS ####

# Wall material (v128)
dhs_data <- dhs_data %>%
  rename(hh_wall = v128)

# Floor material (v127)
dhs_data <- dhs_data %>%
  rename(hh_floor = v127)

# Roof material (v129)
dhs_data <- dhs_data %>%
  rename(hh_roof = v129)

# Create household materials variable
dhs_data <- dhs_data %>%
  mutate(
    hh_materials = case_when(
      # Wall material: improved
      hh_wall %in% c(31, 34, 35, 36, 37, 38, 39) ~ 1,
      # Floor material: improved
      hh_floor %in% c(30, 31, 32, 33, 34) ~ 1,
      # Roof material: improved
      hh_roof %in% c(31, 35, 36, 37, 38, 39) ~ 1,
      # Not dejure resident - treated as unimproved
      hh_wall == 97 | hh_floor == 97 | hh_roof == 97 ~ 0,
      TRUE ~ 0
    )
  ) %>%
  mutate(
    hh_materials = labelled(
      hh_materials,
      c("Unimproved" = 0, "Improved" = 1)
    )
  )
var_label(dhs_data$hh_materials) <- "Household materials quality"

table(dhs_data$hh_materials, useNA = "ifany")




#### SELECT VARIABLES FOR FINAL DATASET ####
dhs_clean <- dhs_data %>%
  select(
    depression_cat, anxiety_cat, 
    women_age, education_woman, num_children, currently_pregnant, 
    residing_status, currently_abstaining, number_of_unions, 
    preg_loss_cat, menstruated_last6wks, has_health_card, 
    pressure_to_pregnant, hh_own_house, decision_making_autonomy, 
    husb_pref_more_same, ipv_justified, 
    area, hh_division, hh_wealth, hh_size_cat, hh_head_sex, 
    currently_working, father_edu, hh_healthcare_dist, 
    hh_health_card = has_health_card,
    hh_media, internet_use, hh_assets, hh_materials,
    v005, v021, v022, WGT
  )

# View the cleaned dataset
glimpse(dhs_clean)
summary(dhs_clean)




#### Journal Standrad WEIGHTED DESCRIPTIVE STATISTICS ####

# Recreate survey design with cleaned data
dhs_design_clean <- svydesign(
  id = ~v021,
  strata = ~v022,
  weights = ~WGT,
  data = dhs_clean,
  nest = TRUE
)



 # n=frequenc, p=percentages
# Weighted Table 1
table1 <- dhs_design_clean %>%
  tbl_svysummary(
    by = depression_cat,
    statistic = list(
      all_continuous() ~ "{mean} ({sd})",
      all_categorical() ~ "{n} ({p})"
    ),
    missing = "no",
    label = list(
      women_age ~ "Age group",
      education_woman ~ "Education level",
      num_children ~ "Number of living children",
      hh_wealth ~ "Wealth index"
    )
  ) %>%
  add_p() %>%
  add_overall() %>%
  bold_labels()

# Print the table
table1













#### SET OUTPUT PATH ####
output_path <- "E:/f drives/Youtube/Playlists 3/Outputs"

# Create output directory if it doesn't exist
if (!dir.exists(output_path)) {
  dir.create(output_path, recursive = TRUE)
  cat("Created output directory:", output_path, "\n")
}



#### CROSS-TABULATION & STATISTICAL TESTS ####

# Weighted cross-tabulation
weighted_table <- svytable(~depression_cat + education_woman, dhs_design_clean)
print(weighted_table)



# Convert to percentages for better interpretation
prop_table <- prop.table(weighted_table, 2) * 100
print(round(prop_table, 2))



# Rao-Scott Chi-square test
rao_scott_test <- svychisq(~depression_cat + education_woman, dhs_design_clean)
print(rao_scott_test)



# Weighted cross-tabulation for decision making autonomy
weighted_table_autonomy <- svytable(~depression_cat + decision_making_autonomy, dhs_design_clean)
print(weighted_table_autonomy)




# Rao-Scott Chi-square test for decision making autonomy
rao_scott_autonomy <- svychisq(~depression_cat + decision_making_autonomy, dhs_design_clean)
print(rao_scott_autonomy)



#### CRUDE ODDS RATIO (FIXED) ####

# Check if decision_making_autonomy exists in the dataset
print("Checking decision_making_autonomy variable:")
print(names(dhs_clean))
print(table(dhs_clean$decision_making_autonomy, useNA = "ifany"))




# Recreate design with all necessary variables
dhs_design_clean <- svydesign(
  id = ~v021,
  strata = ~v022,
  weights = ~WGT,
  data = dhs_clean,
  nest = TRUE
)


 # crude model =,,,,outcome variable = main exposure

# Remove any missing values for decision_making_autonomy before analysis
dhs_clean_complete <- dhs_clean %>%
  filter(!is.na(decision_making_autonomy) & !is.na(depression_cat))

# Recreate design with complete cases
dhs_design_complete <- svydesign(
  id = ~v021,
  strata = ~v022,
  weights = ~WGT,
  data = dhs_clean_complete,
  nest = TRUE
)

# Crude Odds Ratio - Model 1: Decision making autonomy only
crude_model <- svyglm(
  depression_cat ~ decision_making_autonomy,
  design = dhs_design_complete,
  family = quasibinomial()
)




# Get Odds Ratio and Confidence Intervals
OR_crude <- exp(coef(crude_model))
CI_crude <- exp(confint(crude_model))



# Create crude results table
crude_results <- data.frame(
  Variable = names(OR_crude),
  OR = round(OR_crude, 2),
  CI_lower = round(CI_crude[, 1], 2),
  CI_upper = round(CI_crude[, 2], 2),
  P_value = round(summary(crude_model)$coefficients[, 4], 3)
)
print("Crude Odds Ratio - Decision making autonomy only:")
print(crude_results)




# Crude model with multiple variables
crude_model2 <- svyglm(
  depression_cat ~ decision_making_autonomy + women_age + education_woman + hh_wealth,
  design = dhs_design_complete,
  family = quasibinomial()
)




# Get Odds Ratios for crude model 2
OR_crude2 <- exp(coef(crude_model2))
CI_crude2 <- exp(confint(crude_model2))



# Create crude model 2 results
crude_results2 <- data.frame(
  Variable = names(OR_crude2),
  OR = round(OR_crude2, 2),
  CI_lower = round(CI_crude2[, 1], 2),
  CI_upper = round(CI_crude2[, 2], 2),
  P_value = round(summary(crude_model2)$coefficients[, 4], 3)
)
print("Crude Odds Ratio - Multiple variables:")
print(crude_results2)


# 0.000,,,<0.001


#### ADDITIONAL CROSS-TABULATIONS ####

# Cross-tabulation: Depression by Age Group
weighted_table_age <- svytable(~depression_cat + women_age, dhs_design_complete)
print("Depression by Age Group (Weighted):")
print(weighted_table_age)
print("Column percentages:")
print(round(prop.table(weighted_table_age, 2) * 100, 2))




# Rao-Scott Chi-square test for age
rao_scott_age <- svychisq(~depression_cat + women_age, dhs_design_complete)
print(rao_scott_age)

# Cross-tabulation: Depression by Wealth
weighted_table_wealth <- svytable(~depression_cat + hh_wealth, dhs_design_complete)
print("Depression by Wealth Index (Weighted):")
print(weighted_table_wealth)
print("Column percentages:")
print(round(prop.table(weighted_table_wealth, 2) * 100, 2))

# Rao-Scott Chi-square test for wealth
rao_scott_wealth <- svychisq(~depression_cat + hh_wealth, dhs_design_complete)
print(rao_scott_wealth)




# Cross-tabulation: Depression by Media Access
weighted_table_media <- svytable(~depression_cat + hh_media, dhs_design_complete)
print("Depression by Media Access (Weighted):")
print(weighted_table_media)
print("Column percentages:")
print(round(prop.table(weighted_table_media, 2) * 100, 2))

# Rao-Scott Chi-square test for media
rao_scott_media <- svychisq(~depression_cat + hh_media, dhs_design_complete)
print(rao_scott_media)

# Cross-tabulation: Depression by Decision Making Autonomy
weighted_table_autonomy <- svytable(~depression_cat + decision_making_autonomy, dhs_design_complete)
print("Depression by Decision Making Autonomy (Weighted):")
print(weighted_table_autonomy)
print("Column percentages:")
print(round(prop.table(weighted_table_autonomy, 2) * 100, 2))

# Rao-Scott Chi-square test for decision making autonomy
rao_scott_autonomy <- svychisq(~depression_cat + decision_making_autonomy, dhs_design_complete)
print(rao_scott_autonomy)




#### FUNCTION TO CREATE CROSS-TABULATION TABLE ####

# Create a comprehensive Table 2 (Crude associations)
create_crosstab_table <- function(var_name, var_label) {
  # Get weighted table
  formula <- as.formula(paste("~depression_cat +", var_name))
  tab <- svytable(formula, dhs_design_complete)
  
  # Get row percentages
  tab_percent <- prop.table(tab, 2) * 100
  
  # Get Rao-Scott test
  test <- svychisq(formula, dhs_design_complete)
  
  # Create results
  results <- data.frame(
    Variable = var_label,
    Category = dimnames(tab)[[2]],
    `No Depression` = paste0(round(tab[1, ], 0), " (", round(tab_percent[1, ], 1), "%)"),
    `Depression` = paste0(round(tab[2, ], 0), " (", round(tab_percent[2, ], 1), "%)"),
    `P-value` = round(test$p.value, 4)
  )
  
  return(results)
}

# Apply function to create cross-tabulations
crosstab_education <- create_crosstab_table("education_woman", "Education")
crosstab_age <- create_crosstab_table("women_age", "Age Group")
crosstab_wealth <- create_crosstab_table("hh_wealth", "Wealth Index")
crosstab_media <- create_crosstab_table("hh_media", "Media Access")
crosstab_autonomy <- create_crosstab_table("decision_making_autonomy", "Decision Making Autonomy")

# Combine all cross-tabulations
all_crosstabs <- rbind(
  crosstab_education,
  crosstab_age,
  crosstab_wealth,
  crosstab_media,
  crosstab_autonomy
)

print("Comprehensive Cross-tabulation Table:")
print(all_crosstabs)

#### PUBLICATION-READY TABLE 2 (Crude + Adjusted) ####

library(gt)

# Function to create publication-ready table
create_table2 <- function(crude_model, adjusted_model) {
  
  # Get crude results
  crude_tidy <- tidy(crude_model, conf.int = TRUE, exponentiate = TRUE)
  adjusted_tidy <- tidy(adjusted_model, conf.int = TRUE, exponentiate = TRUE)
  
  # Combine results
  table2_data <- crude_tidy %>%
    select(term, estimate, conf.low, conf.high, p.value) %>%
    rename(
      crude_or = estimate,
      crude_lower = conf.low,
      crude_upper = conf.high,
      crude_p = p.value
    ) %>%
    left_join(
      adjusted_tidy %>%
        select(term, estimate, conf.low, conf.high, p.value),
      by = "term"
    ) %>%
    rename(
      adjusted_or = estimate,
      adjusted_lower = conf.low,
      adjusted_upper = conf.high,
      adjusted_p = p.value
    ) %>%
    filter(term != "(Intercept)") %>%
    mutate(
      term = case_when(
        term == "decision_making_autonomy" ~ "Decision Making Autonomy (Ref: No autonomy)",
        term == "women_age" ~ "Age (years)",
        term == "education_woman" ~ "Education (Ref: No/Primary)",
        term == "hh_wealth" ~ "Wealth Index (Ref: Poorest)",
        term == "hh_media" ~ "Household Media (Ref: No media)",
        term == "area" ~ "Place of Residence (Ref: Urban)",
        term == "internet_use" ~ "Internet Use (Ref: No internet)",
        term == "num_children" ~ "Number of Children (Ref: None)",
        TRUE ~ term
      )
    )
  
  # Create gt table
  table2 <- table2_data %>%
    gt() %>%
    tab_header(
      title = "Table 2: Factors Associated with Depression",
      subtitle = "Crude and Adjusted Survey-Weighted Logistic Regression"
    ) %>%
    cols_label(
      term = "Variable",
      crude_or = "Crude OR",
      crude_lower = "95% CI Lower",
      crude_upper = "95% CI Upper",
      crude_p = "P-value",
      adjusted_or = "Adjusted OR",
      adjusted_lower = "95% CI Lower",
      adjusted_upper = "95% CI Upper",
      adjusted_p = "P-value"
    ) %>%
    fmt_number(
      columns = c(crude_or, crude_lower, crude_upper, 
                  adjusted_or, adjusted_lower, adjusted_upper),
      decimals = 2
    ) %>%
    fmt_number(
      columns = c(crude_p, adjusted_p),
      decimals = 3
    ) %>%
    tab_style(
      style = cell_text(weight = "bold"),
      locations = cells_column_labels(everything())
    ) %>%
    tab_style(
      style = cell_fill(color = "lightgray"),
      locations = cells_body(
        columns = c(adjusted_or, adjusted_lower, adjusted_upper, adjusted_p)
      )
    )
  
  return(table2)
}

# Create Table 2
table2 <- create_table2(crude_model2, adjusted_model)
print(table2)











#### SURVEY LOGISTIC REGRESSION ####

# Full adjusted model
adjusted_model <- svyglm(
  depression_cat ~ decision_making_autonomy + women_age + education_woman + 
    num_children + hh_wealth + area + internet_use + hh_media,
  design = dhs_design_complete,
  family = quasibinomial()
)

# Model summary
summary(adjusted_model)

# Odds Ratios with Confidence Intervals
OR_adjusted <- exp(coef(adjusted_model))
CI_adjusted <- exp(confint(adjusted_model))

# Create results table
results_table <- data.frame(
  Variable = names(OR_adjusted),
  OR = round(OR_adjusted, 2),
  CI_lower = round(CI_adjusted[, 1], 2),
  CI_upper = round(CI_adjusted[, 2], 2),
  P_value = round(summary(adjusted_model)$coefficients[, 4], 3)
)

print(results_table)



#### FOREST PLOT ####

library(ggplot2)

# Prepare data for forest plot
forest_data <- tidy(adjusted_model, conf.int = TRUE, exponentiate = TRUE) %>%
  filter(term != "(Intercept)") %>%
  mutate(
    term = case_when(
      term == "decision_making_autonomy" ~ "Decision Making Autonomy",
      term == "women_age" ~ "Age (per year)",
      term == "education_woman" ~ "Education Level",
      term == "hh_wealth" ~ "Wealth Index",
      term == "hh_media" ~ "Media Access",
      term == "area" ~ "Place of Residence",
      term == "internet_use" ~ "Internet Use",
      term == "num_children" ~ "Number of Children",
      TRUE ~ term
    ),
    # Create significance stars
    sig_stars = case_when(
      p.value < 0.001 ~ "***",
      p.value < 0.01 ~ "**",
      p.value < 0.05 ~ "*",
      TRUE ~ ""
    ),
    # Create label with OR and CI
    label_text = paste0(round(estimate, 2), " [", 
                        round(conf.low, 2), "-", 
                        round(conf.high, 2), "]",
                        sig_stars)
  )

# Create forest plot with enhanced features
forest_plot <- ggplot(forest_data, aes(x = estimate, y = reorder(term, estimate))) +
  # Vertical reference line at OR=1
  geom_vline(xintercept = 1, linetype = "dashed", color = "gray50", size = 1) +
  
  # Confidence intervals
  geom_errorbarh(aes(xmin = conf.low, xmax = conf.high), 
                 height = 0.2, color = "steelblue", size = 1.2) +
  
  # Point estimates
  geom_point(size = 4, color = "darkblue") +
  
  # Add OR labels on the right side
  geom_text(aes(x = max(conf.high) * 1.5, label = label_text),
            hjust = 0, size = 3.5, color = "black") +
  
  # Scale and labels
  scale_x_log10(breaks = c(0.5, 0.7, 1, 1.5, 2, 3, 4),
                labels = c("0.5", "0.7", "1.0", "1.5", "2.0", "3.0", "4.0")) +
  
  labs(
    title = "Factors Associated with Depression",
    subtitle = "Adjusted Odds Ratios with 95% Confidence Intervals",
    x = "Adjusted Odds Ratio (95% CI)",
    y = "",
    caption = "*** p < 0.001, ** p < 0.01, * p < 0.05"
  ) +
  
  # Theme customization
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold", size = 16, color = "darkblue"),
    plot.subtitle = element_text(hjust = 0.5, size = 12, color = "gray40"),
    plot.caption = element_text(hjust = 0, size = 10, face = "italic"),
    axis.text.y = element_text(size = 12, face = "bold"),
    axis.text.x = element_text(size = 11),
    axis.title.x = element_text(size = 12, face = "bold"),
    panel.grid.major.y = element_line(color = "gray90", linetype = "dashed"),
    panel.grid.minor = element_blank(),
    panel.border = element_rect(fill = NA, color = "gray70", size = 0.5),
    plot.margin = unit(c(1, 4, 1, 1), "cm")  # Extra right margin for labels
  )

# Display the plot
print(forest_plot)

#### SAVE FOREST PLOT ####
ggsave(file.path(output_path, "forest_plot.png"), forest_plot, width = 10, height = 7, dpi = 300)

cat("\n========================================\n")
cat("Forest plot saved to:\n")
cat(file.path(output_path, "forest_plot.png"), "\n")
cat("========================================\n")


























#### SAVE CROSS-TABULATION RESULTS TO SPECIFIED PATH ####

# Save cross-tabulation results to CSV
write.csv(all_crosstabs, file.path(output_path, "cross_tabulations.csv"), row.names = FALSE)

# Save results table
write.csv(results_table, file.path(output_path, "regression_results.csv"), row.names = FALSE)

# Save crude and adjusted combined results
combined_results <- data.frame(
  Variable = crude_results2$Variable[-1],  # Exclude intercept
  Crude_OR = crude_results2$OR[-1],
  Crude_CI = paste0(crude_results2$CI_lower[-1], "-", crude_results2$CI_upper[-1]),
  Crude_P = crude_results2$P_value[-1],
  Adjusted_OR = results_table$OR[-1],
  Adjusted_CI = paste0(results_table$CI_lower[-1], "-", results_table$CI_upper[-1]),
  Adjusted_P = results_table$P_value[-1]
)
write.csv(combined_results, file.path(output_path, "crude_adjusted_results.csv"), row.names = FALSE)

#### SAVE FOREST PLOT ####
ggsave(file.path(output_path, "forest_plot.png"), forest_plot, width = 8, height = 6, dpi = 300)

#### SAVE TABLE 2 TO WORD ####
library(officer)
library(flextable)

# Convert gt table to flextable for Word export
table2_flex <- as_flextable(table2)

# Create Word document
doc <- read_docx() %>%
  body_add_par("Table 2: Factors Associated with Depression", style = "heading 1") %>%
  body_add_flextable(table2_flex) %>%
  body_add_break() %>%
  body_add_par("Forest Plot", style = "heading 1") %>%
  body_add_img(file.path(output_path, "forest_plot.png"), width = 6, height = 4)

# Save Word document
print(doc, target = file.path(output_path, "Table2_results.docx"))

cat("\n========================================\n")
cat("Cross-tabulation and Regression Analysis Complete!\n")
cat("All results saved to:\n")
cat(output_path, "\n")
cat("========================================\n")
cat("\nSaved files:\n")
cat("- cross_tabulations.csv\n")
cat("- regression_results.csv\n")
cat("- crude_adjusted_results.csv\n")
cat("- forest_plot.png\n")
cat("- Table2_results.docx\n")
cat("========================================\n")




























#### CROSS-TABULATION & STATISTICAL TESTS ####

# Weighted cross-tabulation
weighted_table <- svytable(~depression_cat + education_woman, dhs_design_clean)
print(weighted_table)

# Rao-Scott Chi-square test
svychisq(~depression_cat + education_woman, dhs_design_clean)

# Crude Odds Ratio
crude_model <- svyglm(
  depression_cat ~ emp_level,
  design = dhs_design_clean,
  family = quasibinomial()
)

# Get Odds Ratio and Confidence Intervals
OR_crude <- exp(coef(crude_model))
CI_crude <- exp(confint(crude_model))
print(OR_crude)
print(CI_crude)

# Crude model with multiple variables
crude_model2 <- svyglm(
  depression_cat ~ emp_level + women_age + education_woman + hh_wealth,
  design = dhs_design_clean,
  family = quasibinomial()
)





#### SURVEY LOGISTIC REGRESSION ####

# Full adjusted model
adjusted_model <- svyglm(
  depression_cat ~ emp_level + women_age + education_woman + 
    num_children + hh_wealth + area + internet_use + hh_media,
  design = dhs_design_clean,
  family = quasibinomial()
)

# Model summary
summary(adjusted_model)

# Odds Ratios with Confidence Intervals
OR_adjusted <- exp(coef(adjusted_model))
CI_adjusted <- exp(confint(adjusted_model))

# Create results table
results_table <- data.frame(
  Variable = names(OR_adjusted),
  OR = round(OR_adjusted, 2),
  CI_lower = round(CI_adjusted[, 1], 2),
  CI_upper = round(CI_adjusted[, 2], 2),
  P_value = round(summary(adjusted_model)$coefficients[, 4], 3)
)

print(results_table)

#### PUBLICATION-READY TABLE 2 ####

# Tidy the model results
tidy_model <- tidy(adjusted_model, conf.int = TRUE, exponentiate = TRUE) %>%
  mutate(
    term = case_when(
      term == "(Intercept)" ~ "Intercept",
      term == "emp_level" ~ "Women's Empowerment",
      term == "women_age" ~ "Age (years)",
      term == "education_woman" ~ "Education",
      term == "num_children" ~ "Number of Children",
      term == "hh_wealth" ~ "Wealth Index",
      term == "area" ~ "Place of Residence",
      term == "internet_use" ~ "Internet Use",
      term == "hh_media" ~ "Household Media",
      TRUE ~ term
    )
  ) %>%
  filter(term != "Intercept") %>%
  select(term, estimate, conf.low, conf.high, p.value)

# Create publication table
table2 <- tidy_model %>%
  gt() %>%
  tab_header(
    title = "Table 2: Factors Associated with Depression",
    subtitle = "Survey-weighted logistic regression analysis"
  ) %>%
  cols_label(
    term = "Variable",
    estimate = "Adjusted OR",
    conf.low = "95% CI Lower",
    conf.high = "95% CI Upper",
    p.value = "p-value"
  ) %>%
  fmt_number(
    columns = c(estimate, conf.low, conf.high),
    decimals = 2
  ) %>%
  fmt_number(
    columns = p.value,
    decimals = 3
  )

print(table2)

#### FOREST PLOT ####

# Prepare data for forest plot
forest_data <- tidy_model %>%
  filter(term != "Intercept")

ggplot(forest_data, aes(x = estimate, y = reorder(term, estimate))) +
  geom_vline(xintercept = 1, linetype = "dashed", color = "gray50") +
  geom_errorbarh(aes(xmin = conf.low, xmax = conf.high), 
                 height = 0.2, color = "steelblue") +
  geom_point(size = 3, color = "steelblue") +
  scale_x_log10() +
  labs(
    title = "Factors Associated with Depression",
    x = "Adjusted Odds Ratio (95% CI)",
    y = ""
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"),
    axis.text.y = element_text(size = 10)
  )

#### SAVE CLEANED DATASET ####

# Save as RDS file
saveRDS(dhs_clean, "outputs/dhs_clean_data.rds")

# Save as Stata file (if needed)
# write_dta(dhs_clean, "outputs/dhs_clean_data.dta")

# Save as CSV
write_csv(dhs_clean, "outputs/dhs_clean_data.csv")

#### SAVE RESULTS TO WORD ####

# Convert gt table to flextable for Word export
table2_flex <- as_flextable(table2)

# Create Word document
doc <- read_docx() %>%
  body_add_par("Table 2: Factors Associated with Depression", style = "heading 1") %>%
  body_add_flextable(table2_flex) %>%
  body_add_break() %>%
  body_add_par("Forest Plot", style = "heading 1")

# Save Word document
print(doc, target = "outputs/Table2_results.docx")

#### COMPLETION MESSAGE ####
cat("\n========================================\n")
cat("Analysis complete!\n")
cat("Cleaned data and results saved to outputs folder.\n")
cat("========================================\n")







