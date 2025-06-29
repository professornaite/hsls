

# Perform within-group analysis
within_group_analysis <- function(df, group_var) {
  unique_groups <- unique(df[[group_var]])
  group_stats <- list()
  
  for (group in unique_groups) {
    group_df <- subset(df, df[[group_var]] == group)
    group_stats[[group]] <- summary(group_df)
  }
  
  return(group_stats)
} 
df


# Perform within-group analysis for race
race_group_stats <- within_group_analysis(df, "math_score")
print("Race Group Statistics:")
print(race_group_stats)

# Perform within-group analysis for gender
gender_group_stats <- within_group_analysis(df, "racial_group")
print("Gender Group Statistics:")
print(gender_group_stats)
