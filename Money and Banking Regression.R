#In case you want to clear environment 
#rm(list=ls())

```{r setup, include=TRUE}
# LOADING LIBRARIES
library(readxl)
library(tidyverse)
library(stargazer)

# IMPORT DATA
df <- read_excel("~/Documents/School/Money and Banking/Thesis/Fred Infrastructure and GDP 2.xls", 
                 skip = 17)

# CHECK COLUMN NAMES
print(colnames(df))

# RENAME COLUMNS (ensure the names are correct)
df <- df %>% rename(
  DATE = observation_date,
  GDP = GDPC1_PCH,
  UNEMP = UNRATE_PCH,
  CPI = FPCPITOTLZGUSA_PCH,
  HIGH = TLHWYCONS_PCH,
  GOVEX = G160581A027NBEA_PCH,
  PINDEX = PCU336510336510P_PCH,
  HWORK = IPUDN23731L200000000_PCH,
  RIDER = TRANSIT_PCH
)

# LINEAR MODELS AND RESULTS
#Model 1
#model_one <- lm(UNEMP ~ CPI, data = df)
#model_two <- lm(UNEMP ~ CPI + GDP, data = df)
#model_three <- lm(UNEMP ~ CPI + GDP + DEBT, data = df)

model_one <- lm(GDP ~ HIGH, data = df)
model_two <- lm(GDP ~ HIGH + GOVEX, data = df)
model_three <- lm(GDP ~ HIGH + GOVEX + PINDEX, data = df)
model_four <- lm(GDP ~ HIGH + GOVEX + PINDEX + HWORK, data = df)
model_five <- lm(GDP ~ HIGH + GOVEX + PINDEX + HWORK + RIDER, data = df)


#merged_data <- merge(GDP, HIGH, by = "YEAR") 
#merged_data <- merge(merged_data, GOVEX, by = "YEAR") 
#merged_data <- merge(merged_data, PINDEX, by = "YEAR") 
#merged_data <- merge(merged_data, HWORK, by = "YEAR") 
#merged_data <- merge(merged_data, RIDER, by = "YEAR") 


# PRINT RESULTS
stargazer(model_one, model_two, model_three, 
          title = "Linear Regression Results", 
          align = TRUE, 
          type = "html", 
          out = "linear_model_results.html")

# PLOT RESIDUALS FOR MODEL ONE
par(mfrow = c(1, 3))  # Set up a 1x3 plotting area for three plots

# Residuals vs. Fitted for Model One
plot(fitted(model_one), residuals(model_one),
     main="Residuals vs. Fitted for Model One",
     xlab="Fitted Values", ylab="Residuals")
abline(h=0, col="#7E9BBC", lty=2)  # Horizontal line at y=0

# Residuals vs. Fitted for Model Two
plot(fitted(model_two), residuals(model_two),
     main="Residuals vs. Fitted for Model Two",
     xlab="Fitted Values", ylab="Residuals")
abline(h=0, col="#7E9BBC", lty=2)

# Residuals vs. Fitted for Model Three
plot(fitted(model_three), residuals(model_three),
     main="Residuals vs. Fitted for Model Three",
     xlab="Fitted Values", ylab="Residuals")
abline(h=0, col="#7E9BBC", lty=2)

# Reset plotting area
par(mfrow = c(1, 1))

stargazer(model_one, model_two, model_three, 
          title="Results", align=TRUE, 
          type = "html", out = "linearmodel_1.html")

stargazer(model_one, model_two, model_three, model_four, model_five, 
          title="Results", align=TRUE, 
          type = "html", out = "linearmodel_1.html")

stargazer(model_one, model_two, model_three, 
          title="Results", align=TRUE, 
          type = "text")

browseURL("linearmodel_1.html")
print(linearmodel_1.html)
# PLOT RESIDUALS
#plot(fitted(model_one), residuals(model_one),
#     main="Residuals vs. Fitted Values",
#     xlab="Fitted Values", ylab="Residuals")
#abline(h=0, col="#7E9BBC", lty=7)  # Adds a horizontal line at y=0

