# mixture modeling analysis

library(tidyverse)
library(readr)

data <- read.csv("data/w1w2.csv")
dim(data)
View(data)

data %>% select(
  x1race,
  x1sex,
  
  )
