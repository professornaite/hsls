# mixture modeling analysis prep

library(tidyverse)
library(dplyr)
library(tidyr)
library(ggplot2)
library(readr)
#install.packages("poLCA")
library(poLCA)

data <- read.csv("data/w1w2.csv")
dim(data)
#View(data)

# gather variable names
varnames_df <- data.frame(variable = names(data))
varnames_df

# count variables
varnames_df %>% count()

# identify x variables
x_vars <- names(data)[grep("^x", names(data))]
print(x_vars)

## original variables
data %>% 
  as_tibble() %>% 
  dplyr::select(
    x1iepflag, # iep flag
    x1sex,
    x2sex,
    x1black,
    x2black,
    s1mperson1,
    s2mperson1,
    s1mperson2,
    s2mperson2,
    s1menjoying,
    s2menjoying,
    s1mwaste,
    s2mwaste,
    s1mboring,
    s2mboring,
    s1muselife,
    s2muselife,
    s1mskills,
    s2mskills,
    s1mtchtreat,
    s2mtchtreat,
    s1mtchintrst,
    s2mtchintrst,
    s1mtcheasy,
    s2mtcheasy,
    w1student,
    w2student
  ) -> df

str(df)

#install.packages("survey")
library(survey)
design <- svrepdesign(
  weights = ~w2w1stu,
  repweights = "w2w1stu", # Regex pattern matching replicates
  type = "BRR",  # HSLS:09 method
  mse = TRUE,    # For mean squared error
  data = df
)

# missing data
neg_codes <- c(-9, -8, -7, -1)
## replace missing values with NA
df[] <- lapply(df, function(x) ifelse(x %in% neg_codes, NA, x))
colSums(is.na(df))
## omit missing values
df1 <- na.omit(df)
colSums(is.na(df1))

# check variable types
df1[] <- lapply(df1, as.factor)
str(df1)

# create a disability flag
df1 <- df1 %>%
  mutate(
    black_disability_flag = ifelse(x1iepflag == 1, 1, 0)
  )

str(df1)

# latent constructs:
latent_constructs <- c(
  "s1mperson1", "s1mperson2", "s1menjoying", 
  "s1mwaste", "s1mboring", "s1muselife", "s1mskills"
)

# summary by IEP status: 
df1 %>%
  group_by(x1iepflag) %>%
  summarise(across(all_of(latent_constructs), ~mean(as.numeric(as.character(.)), na.rm = TRUE)))

# statistical testing
for (var in latent_constructs) {
  print(var)
  print(chisq.test(table(df1[[var]], df1$x1iepflag)))
}

# Create formula for poLCA
lca_formula <- as.formula(
  paste("cbind(", paste(latent_constructs, collapse = ", "), ") ~ 1")
)

# latent class analysis
set.seed(123) # For reproducibility

lca_results <- list()
bic_values <- numeric()

for (k in 2:5) {
  lca_results[[k]] <- poLCA(lca_formula, data = df1, nclass = k, na.rm = TRUE, maxiter = 1000)
  bic_values[k] <- lca_results[[k]]$bic
}

# Find the best number of classes (lowest BIC)
best_k <- which.min(bic_values[2:5]) + 1
cat("Best number of classes by BIC:", best_k, "\n")


# inspect best model
best_lca <- lca_results[[best_k]]

# View item-response probabilities
print(best_lca$probs)

# View class sizes
print(best_lca$P)

# assign membership to each student
df1$latent_class <- best_lca$predclass
table(df1$latent_class)

# extract probabilities for each class
library(dplyr)
library(tidyr)

# Extract the item-response probabilities
probs_list <- best_lca$probs

# For each variable, get the probability for the highest response (assuming "4" is highest)
profile_df <- lapply(names(probs_list), function(var) {
  prob_matrix <- as.data.frame(probs_list[[var]])
  prob_matrix$Response <- rownames(prob_matrix)
  prob_matrix$Variable <- var
  prob_matrix
}) %>% bind_rows()

# Filter for the highest response (modify if your coding is different)
profile_df <- profile_df %>% filter(Response == max(Response))

# Reshape for plotting
profile_long <- profile_df %>%
  pivot_longer(
    cols = starts_with("Pr"),
    names_to = "Class",
    values_to = "Probability"
  ) %>%
  mutate(Class = factor(gsub("Pr\\.", "Class ", Class), levels = paste("Class", 1:3)))


# visualize class profiles
library(ggplot2)

ggplot(profile_long, aes(x = Variable, y = Probability, color = Class, group = Class)) +
  geom_line(size = 1.2) +
  geom_point(size = 2) +
  labs(
    x = "Question",
    y = "Probability of Highest Response",
    color = "Latent Class",
    title = "Latent Class Profile Plot (3-Class Solution)"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))







##############################
##############################


# teacher related variables
teacher_vars <- grep("^s1mtch", names(df1), value = TRUE)
print(teacher_vars)

# summarize by IEP status
df1 %>%
  group_by(x1iepflag) %>%
  summarise(across(all_of(teacher_vars), ~mean(as.numeric(as.character(.)), na.rm = TRUE)))

