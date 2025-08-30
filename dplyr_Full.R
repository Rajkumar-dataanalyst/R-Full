# ------------------------------------------------------------------------------
# Comprehensive dplyr Cheat Sheet in a single code block
# ------------------------------------------------------------------------------

# Sample Data-Frame
df <- tibble(
  id = 1:5,
  name = c("Alice", "Charlie", "Bob", "Eve", "Dave"),
  age = c(25, 30, 20, 35, 40),
  department = c("HR", "Tech", "Tech", "HR", "Management"),
  salary = c(50000, 80000, 70000, 75000, 100000)
)

# ------------------------------------------------------------------------------
# 1. filter()
filter_df <- filter(df, department == "Tech" & age > 20)

# 2. select()
# Keep salary this time
select_df <- select(filter_df, id, name, department, salary)

# 3. arrange()
arranged_df <- arrange(select_df, desc(id))

# 4. mutate()
mutated_df <- mutate(arranged_df, annual_bonus = 0.1 * salary)

# 5. summarise()
summary_df <- summarise(mutated_df, avg_salary = mean(salary), max_salary = max(salary))

# 6. group_by()
grouped_df <- df %>% group_by(department) %>% summarise(count = n(), avg_age = mean(age))

# 7. count()
count_df <- count(df, department)

# 8. rename()
renamed_df <- rename(df, department_name = department)

# 9. distinct()
unique_departments <- distinct(df, department)

# 10. left_join()
df2 <- tibble(id = 1:5, city = c("Delhi", "Mumbai", "Bangalore", "Hyderabad", "Chennai"))
joined_df <- left_join(df, df2, by = "id")

# 11. pipe %>% (combining operations smoothly)
pipelined_df <- df %>% 
  filter(salary > 50000) %>% 
  select(id, name, department, salary) %>% 
  mutate(salary_plus_10 = salary * 1.1) %>% 
  arrange(salary_plus_10)

# ------------------------------------------------------------------------------
# Prints (optional, for checking output)

print("filter_df:")
print(filter_df)

print("select_df:")
print(select_df)

print("arranged_df:")
print(arranged_df)

print("mutated_df:")
print(mutated_df)

print("summary_df:")
print(summary_df)

print("grouped_df:")
print(grouped_df)

print("count_df:")
print(count_df)

print("renamed_df:")
print(renamed_df)

print("unique_departments:")
print(unique_departments)

print("joined_df:")
print(joined_df)

print("pipelined_df:")
print(pipelined_df)

# ------------------------------------------------------------------------------
