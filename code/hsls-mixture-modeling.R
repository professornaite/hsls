# mixture modeling analysis

library(tidyverse)
library(dplyr)
library(tidyr)
library(ggplot2)
library(readr)
#install.packages("poLCA")
library(poLCA)

data <- read.csv("data/w1w2.csv")
dim(data)
View(data)

data %>% select(
  x1race,
  x1sex,
  x1black,
  mathid11,
  mathid12,
  mathid13,
  mathid14,
  mathid15,
  mathid21,
  mathid22,
  mathid23,
  mathid24,
  mathid25,
  w2w1stu
  )



mathid1_vars <- c("mathid11", "mathid12", "mathid13", "mathid14", "mathid15")
mathid2_vars <- c("mathid21", "mathid22", "mathid23", "mathid24", "mathid25")

data_mathid1 <- data %>% select(all_of(mathid1_vars))
data_mathid2 <- data %>% select(all_of(mathid2_vars))

## LCA without covariatates
f1 <- cbind(mathid11, mathid12, mathid13, mathid14, mathid15) ~ 1
f2 <- cbind(mathid21, mathid22, mathid23, mathid24, mathid25) ~ 1

## LCA with covariates
f1 <- cbind(mathid11, mathid12, mathid13, mathid14, mathid15) ~ x1race + x1sex + x1black

## create a grouping variable

# discrete measures


# continuous measures

