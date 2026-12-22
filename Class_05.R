
#### Introductions of R studios ####

#### Part o1: Basics of R Studios ####


# simply addition
1+4

# simple division

50/7


# rounding

round(x=3.1416, digits=1)



help(round)


#shortcut for help
#f1


# R is a object oriented language




x <- "This is a string"

class(x)


gender <- "Male male"
class(gender)





#### Vector ####


z <- c(3,4,7,10)

class(z)

z^2


round(sqrt(z),2)



# basics

sum(z)

mean(z)

sd(z)






#### Extracting values from a vector ####


z[4] # extracts the 4th element of vector z
z[2] # extracts the 2nd element of vector z

z[3:4]  # extracts thee lement from index 3 to 4 of vector z

z[c(2,4)] # extracts elements at positions 2 and 4



#### Function( TRUE, FALSE, T, F) ####

# Sorting
z <-c(10,15,3,12,9)

sort( z, decreasing = FALSE)
sort( z, decreasing = TRUE)



# Logical
z>10

z==10

# Conditional Subsetting 



z[T]

z>10



# Logical operator

# > greater than, < less than
# >= greater or equal
# <= less or equal
# == equal
# | OR operation
# & AND operation


z[z>10]



#### Factor( if the values are characters)  ####



gender <- c("Male","Female", "Male","Female")
            
 gender_factor <- factor(gender)           
 gender_factor          
            
            
 #### Factor( if the values are numeric)  ####         
            
            
 gender <- c(1,1,1,1,0,0)            
            
            
            
gender_factor <- factor(gender, levels=c(0,1,2), labels = c( "Male", "Female", "Others"))          
            
 gender_factor          
            
 contrasts(gender_factor)         
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
 #### Part 02: Funcstions  of R Studios ####         
            
            
 # install.packages("haven")
            # install.packages("foreign")
            
 library(readxl)
 library(haven)
 library(tidyverse)
            
            
 # read Excel file into R
my_data <- read_excel("E:\\f drives\\Youtube\\Playlists 3\\New Codes\\Data\\covid patient health data.xlsx")
            
View(my_data)      # open dataset in spreadsheet-like viewer
head(my_data)      # show first 6 rows
head(my_data, n = 10)  # show first 10 rows
            
str(my_data)       # structure of dataset (types of variables, etc.)
dim(my_data)       # number of rows and columns
            
            


#### Create a Variable ####

# sub+verb+object
# dataset$new_variable_Name <- factor(dataset$old_variable_Name,
                                 #levels = c(0,1),
                                  #labels = c("Female", "Male"))


my_data$Gender2<- factor(my_data$Gender,
                         levels = c(0,1),
                         labels = c("Female", "Male"))



my_data$Education <- factor(my_data$Education_Level,
                            levels = c(1,2,3,4,5),
                            labels = c("None","Primary","Secondary","Higher Secondary","PhD"))



# levels : Unique values
# human-readable names assign those levels


str(my_data)


#### Tidyverse (select,group_by,filter,summarise, mutate) ####

library(tidyverse)
library(dplyr)
# pipe operator (%>%)
# shortcut: ctrl+shift+M(windows),mack(cmd)

# select
#my_data %>% 
 # select(ID, Age, Gender,Gender2)


# mutate: creating a new variable
my_data <- my_data %>% 
  mutate(
    Gender3 = factor(Gender,
                     levels= c(0,1),
                     labels= c("Male", "Female")),
    BMI = round(Weight/(Height/100)^2, 2),  # BMI Formula
    BMI_cat = case_when(
      BMI<18.5 ~ "Underweight",
      BMI >= 18.5 & BMI <= 24.9 ~ "Healthy",
      BMI >24.9 ~ "Overweight"
    ))
  


#### Group by and Summarize ####

my_data %>% 
  group_by(Gender2, BMI_cat) %>% 
  summarise(
    mean=mean(Sys_BP),
    standard_deviation =sd(Sys_BP)
  )


my_data %>% 
  group_by(Diabetes_Status) %>% 
  summarise(
    average_glucose = mean(Glucose_Level),
    average_age = mean(Age),
    average_bmi= mean(BMI),
    number_of_population= n()
  )


#### Filtering ####

my_data %>% 
  filter(Age >50 & BMI>24.9) %>% 
  group_by(Diabetes_Status) %>% 
  summarise(avg=mean(Glucose_Level))




#### Missing Values ####


sum(is.na(my_data))


my_data %>% 
  drop_na(Age)






#### Multivariables to factors ####



my_data <- my_data %>% 
  mutate(
    across(is.integer, factor), # convert all integer variables into factor
    across(c(Hypertension_Status, Diabetes_Status),
           ~factor(.x,
                   levels = c(0,1),
                   labels = c("No","yes")))
  )


str(my_data)



#### Part 03: Visualizations of R Studios ####


#### LOAD PACKAGES ####
            
library(dplyr)
library(ggplot2)
 library(car)
            
            
            
 #### IMPORT DATA ####
            
 data_1 <- read.csv(
              "D:\\COURSE PAID\\R Batch Naim Vai\\Portfolio project\\Dataset\\diabetes - diabetes.csv"
            )
#### CHECK DATA ####
View(data_1)
str(data_1)
summary(data_1)
head(data_1)
            
##### Covert Variables ####
data_1$Diabetes <- factor(
              data_1$Diabetes,
              levels = c("No", "Yes")
            )
            
            
            
#### Histogram ####
# Hist(Dataset$Variable name)
 data("mtcars")           
hist(mtcars$mpg)          
            
# main(title)
# xlab = x axis label
# ylab = y axis label
# col = color

hist(mtcars$mpg,
     main = "Distribution of MPG",
     xlab = " Miles Per Gallon",
     ylab = "Frequency",
     col = "skyblue",
     boarder = "red")
            
            
            
            
            
            
            
#### Boxplot ####           
            
 boxplot(mtcars$mpg)           
            
            
            
boxplot(mtcars$mpg,
        main = "Boxplot of MPG",
        ylab = "Miles Per Gallon",
        col = "skyblue")          
            
            
            
            
 #### Scatter Plot ####           
# Plot(Dataset$var1, dataset$var2)            
            
 plot(mtcars$mpg, mtcars$hp)           
            
            
plot(mtcars$mpg, mtcars$hp,
     main = " Horsepower vs MPG",
     xlab = "Horsepower",
     ylab = "Miles Per Gallon",
     col = 'pink',
     pch = 15)            
            
            
            
            
            
            
#### Bar plot ####           
            
barplot(table(mtcars$cyl))          
            
            
            

barplot(table(mtcars$cyl),
        main = "Cars by Cylinders",
        xlab = "Cylinders",
        ylab = "Frequency",
        col = c("skyblue","green","lightgreen"))          

            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            