# R for data science school analysis
# focus on graphics and communicating data

# packages
require(dplyr)

# reproducibility seed
set.seed(123)

# create n=100 observations
df <- data.frame(
  student_id = 1:100,
  racial_group = sample(c("black", "white", "latino", "other"), 100, replace = TRUE),
  age = sample(13:18, 100, replace = TRUE),
  math_score = sample(0:100, 100, replace = TRUE),
  homework_score = sample(0:3, 100, replace = TRUE),
  study_days_per_week = sample(1:7, 100, replace = TRUE),
  parents_income = sample(10000:250000, 100, replace = TRUE),
  us_region = sample(c("south", "southeast", "east", "west", "north", "midwest", "other"), 100, replace = TRUE),
  math_identity_score = runif(100, -1, 1),
  math_selfeff_score = runif(100, -1, 1),
  teacher_race = sample(c("black", "white", "other"), 100, replace = TRUE)
)

# transform variables
proportions <- c(black = 0.13, white = 0.67, latino = 0.11, asian = 0.08, other = 0.02)
df$racial_group <- data.frame(
  racial_group = sample(names(proportions), 100, replace = TRUE, prob = proportions)
)
summary(df)
table(df$racial_group)

# Print the updated dataset
head(df)
tail(df)

df$math_score <- 10 * df$study_days_per_week + 10 * df$homework_score


# Print the first few rows of the dataset
head(df, n = 10)
tail(df, n = 10)

lm(df$math_score ~ df$study_days_per_week)
lm(df$math_score ~ df$study_days_per_week + df$homework_score)
lm(df$math_score ~ df$study_days_per_week + df$homework_score + df$age)

cor.yx1 = cor(df$math_score, df$homework_score)
cor.yx2 = cor(df$math_score, df$study_days_per_week)
sum(cor.yx1, cor.yx2)

df <- as_tibble(df)

df %>% 
  mutate(math_proficiency == 1, racial_group == "black")



# quick tests
cor(df$math_identity_score, df$math_selfeff_score)
plot(df$math_identity_score, df$math_selfeff_score)
table(df$racial_group)
table(df$us_region)
table(df$study_days_per_week)
table(df$homework_score)
mean(df$parents_income)
mean(df$math_score)
