



#### Day 02 ####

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



# FAMILY = QUASIBINOMIAL() IN SURVEY LOGISTIC REGRESSION


# What is "family"?

# The 'family' argument tells R the distribution of the outcome variable
# and the link function used in the generalized linear model (GLM).

# Common families:
# gaussian()      -> Continuous outcome (Linear regression)
# binomial()      -> Binary outcome (Logistic regression)
# quasibinomial() -> Binary outcome (Survey logistic regression)
# poisson()       -> Count outcome (Poisson regression)
# quasipoisson()  -> Overdispersed count outcome




# Why use quasibinomial()?

# DHS, MICS, NHANES, and similar surveys use:
#   - Sampling weights
#   - Cluster sampling (PSU)
#   - Stratification
#
# These violate the assumptions of ordinary logistic regression.
#
# The survey package recommends using:
#
# family = quasibinomial()
#
# because it provides robust variance estimation for complex survey data.

# Binomial vs Quasibinomial


# binomial()

#  Standard logistic regression
#  Uses binomial likelihood
#  Suitable for Simple Random Sampling (SRS)

# quasibinomial()

#  Survey-weighted logistic regression
#  Uses quasi-likelihood
#  Allows variance to differ from the theoretical binomial variance
#  Recommended for complex survey designs


# Do coefficients change?


# NO.

# Beta coefficients (β)        -> Same
# Odds Ratios (OR)             -> Same
# Predicted probabilities      -> Same
# Confidence Intervals         -> Nearly identical
#
# Main difference:
# Standard errors are estimated more appropriately for survey data.


# When to use binomial()


glm(
  outcome ~ x1 + x2,
  family = binomial()
)

# Use when:
# Simple Random Sample
# No weights
# No clusters
# No strata



# When to use quasibinomial()


svyglm(
  outcome ~ x1 + x2,
  design = survey_design,
  family = quasibinomial()
)

# Use when:
#  DHS
#  MICS
#  NHANES
#  National surveys
#  Weighted survey analysis




# Example (BDHS)


test_model <- svyglm(
  depression_cat ~ decision_making_autonomy +
    women_age +
    education_woman +
    hh_wealth,
  design = dhs_design_complete,
  family = quasibinomial()
)


test_model

# Outcome:
# depression_cat (0 = No, 1 = Yes)

# Model:
# Survey-weighted logistic regression

# Link:
# Logit


# Interpretation


# exp(coef(model))
#
# gives Odds Ratios (OR)

# confint(model)
#
# gives 95% Confidence Intervals

# summary(model)
#
# gives coefficients, standard errors,
# t-values and p-values.




# Key Points



#  Binary outcome → Logistic regression
#  Simple random sample → glm(..., family = binomial())
#  Complex survey → svyglm(..., family = quasibinomial())
# Recommended for DHS, MICS, NHANES, BDHS, NDHS
#  Produces valid inference by accounting for survey design



# glm()     + binomial()      = Standard Logistic Regression
#
# svyglm()  + quasibinomial() = Survey Logistic Regression
#
# Binary outcome + Complex survey = quasibinomial()



# Crude Odds Ratio - Model 1: Decision making autonomy only
crude_model <- svyglm(
  depression_cat ~ decision_making_autonomy,
  design = dhs_design_complete,
  family = quasibinomial()
)




# Get Odds Ratio and Confidence Intervals
OR_crude <- exp(coef(crude_model))
CI_crude <- exp(confint(crude_model))


OR_crude
CI_crude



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

# 1-0.83=17%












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





#Rao–Scott Chi-Square Test is a modified version of the Pearson Chi-Square test that is specifically designed for complex survey data.

#It adjusts for: Sampling weights, Clustering (Primary Sampling Units, PSU), Stratification

# As a result, it provides a more accurate p-value than the ordinary Pearson Chi-square test.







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














