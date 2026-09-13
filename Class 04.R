


#### Load packages ####

library(plotrix)
library(ggplot2)




#### BUILT in Dataset ####

data(mtcars)


head(mtcars)



str(mtcars)

summary(mtcars)


names(mtcars)













#### LOAD REQUIRED PACKAGE ####

# plotrix package is needed for 3D Pie Chart
# Install only once if plotrix is not installed
#install.packages("plotrix")

# Load plotrix package
library(plotrix)



#### EXPLORE BUILT-IN DATASET ####

# We will use mtcars built-in dataset
# mtcars contains information about different car models
data(mtcars)

# View first 6 rows of mtcars dataset
head(mtcars)

# View structure of the dataset
str(mtcars)

# View summary statistics
summary(mtcars)

# View column names
names(mtcars)



#### UNDERSTANDING VARIABLES ####

# cyl = Number of cylinders
# gear = Number of forward gears
# am = Transmission type

# am = 0 means Automatic
# am = 1 means Manual

# Frequency table of cylinders
table(mtcars$cyl)

# Frequency table of gears
table(mtcars$gear)

# Frequency table of transmission
table(mtcars$am)



#### SIMPLE BAR CHART ####

# Create frequency table for number of cylinders
cylinder_table <- table(mtcars$cyl)

# Display frequency table
cylinder_table

# Create simple bar chart
barplot(
  cylinder_table,                     # Data used for bar chart
  main = "Number of Cars by Cylinders", # Main title
  xlab = "Number of Cylinders",       # X-axis label
  ylab = "Number of Cars"             # Y-axis label
)



#### SIMPLE BAR CHART WITH NAMES ####

# Create frequency table for transmission type
transmission_table <- table(mtcars$am)

# Add meaningful names
names(transmission_table) <- c("Automatic", "Manual")

# Display frequency table
transmission_table

# Create bar chart
barplot(
  transmission_table,                    # Frequency data
  main = "Cars by Transmission Type",    # Chart title
  xlab = "Transmission",                 # X-axis label
  ylab = "Number of Cars"                # Y-axis label
)



#### COMPOUND BAR CHART / GROUPED BAR CHART ####

# Create cross-tabulation between cylinders and transmission
compound_table <- table(mtcars$cyl, mtcars$am)

# Display table
compound_table

# Rows represent number of cylinders
# Columns represent transmission type
# 0 = Automatic
# 1 = Manual

# Add names to transmission columns
colnames(compound_table) <- c("Automatic", "Manual")

# Create grouped / compound bar chart
barplot(
  compound_table,                         # Cross-tabulated data
  beside = TRUE,                          # TRUE creates side-by-side bars
  main = "Cylinders by Transmission",     # Chart title
  xlab = "Transmission Type",             # X-axis label
  ylab = "Number of Cars",                # Y-axis label
  legend.text = c("4 Cylinders",
                  "6 Cylinders",
                  "8 Cylinders")           # Legend labels
)








#### UNDERSTANDING COMPOUND BAR CHART ####

# beside = TRUE means bars are displayed next to each other

# For example:
# Automatic transmission will have separate bars
# for 4-cylinder, 6-cylinder and 8-cylinder cars

# Manual transmission will also have separate bars
# for 4-cylinder, 6-cylinder and 8-cylinder cars



#### STACKED BAR CHART ####

# Use the same cross-tabulation
stack_table <- table(mtcars$cyl, mtcars$am)

# Display table
stack_table

# Add meaningful column names
colnames(stack_table) <- c("Automatic", "Manual")

# Create stacked bar chart
barplot(
  stack_table,                            # Cross-tabulated data
  beside = FALSE,                         # FALSE creates stacked bars
  main = "Cylinders by Transmission",     # Chart title
  xlab = "Transmission Type",             # X-axis label
  ylab = "Number of Cars",                # Y-axis label
  legend.text = c("4 Cylinders",
                  "6 Cylinders",
                  "8 Cylinders")           # Legend
)












