# ---------------------------------------------------------------------------
# COMPREHENSIVE LIST OPERATIONS IN R
# ---------------------------------------------------------------------------
# A List in R is a collection of elements that can be of different types.

# ---------------------------------------------------------------------------
# 1. CREATION OF LISTS
# ---------------------------------------------------------------------------
# a. List with different elements and naming
mylist <- list(
  name = "Charlie",
  age = 30,
  scores = c(90, 82, 95),
  is_pass = TRUE,
  department = factor("Physics"),
  birthdate = as.Date("1994-06-15"),
  languages = list("R", "Python", "SQL")
)

cat("Mylist:\n")
print(mylist)

# b. Unnamed List
unnamedlist <- list(100, "foo", TRUE)

cat("\nUnnamed List:\n")
print(unnamedlist)

# ---------------------------------------------------------------------------
# 2. INDEXING, ACCESSING, REPLACING
# ---------------------------------------------------------------------------
# Access by name
cat("\nName from mylist:\n")
print(mylist$name)

# Access by index
cat("\nFirst element of unnamedlist:\n")
print(unnamedlist[[1]])

# Access sublist
cat("\nSublist of first 2 elements:\n")
print(unnamedlist[1:2])

# ---------------------------------------------------------------------------
# 3. ADDING OR MODIFYING
# ---------------------------------------------------------------------------
# Adding a new element
mylist$email <- "charlie@example.com"

cat("\nMylist after adding email:\n")
print(mylist)

# Modifying existing element
mylist$age <- 35

cat("\nMylist after modifying age:\n")
print(mylist)

# ---------------------------------------------------------------------------
# 4. REMOVING ELEMENTS
# ---------------------------------------------------------------------------
mylist$email <- NULL
cat("\nMylist after removing email:\n")
print(mylist)

# ---------------------------------------------------------------------------
# 5. COMBINING LISTS
# ---------------------------------------------------------------------------
listA <- list(apple = 1, banana = 2)
listB <- list(cherry = 3, date = 4)

combined <- c(listA, listB)

cat("\nCombined List:\n")
print(combined)

# ---------------------------------------------------------------------------
# 6. RESTRUCTURING
# ---------------------------------------------------------------------------
# Unlist converts into vector
vec <- unlist(mylist$scores)

cat("\nUnlisted scores:\n")
print(vec)

# ---------------------------------------------------------------------------
# 7. NAMES OF ELEMENTS
# ---------------------------------------------------------------------------
cat("\nNames of elements in mylist:\n")
print(names(mylist))

# ---------------------------------------------------------------------------
# 8. LOOPING OVER LISTS
# ---------------------------------------------------------------------------
cat("\nUsing for loop:\n")
for (item in mylist) {
  print(item)
}

cat("\nUsing lapply:\n")
lapply(mylist, print)

cat("\nUsing sapply (simplify output to vector or matrix if possible):\n")
sapply(mylist, class)

# ---------------------------------------------------------------------------
# 9. APPLYING FUNCTIONS TO LISTS
# ---------------------------------------------------------------------------
# Multiply all elements in a numeric list by 2
numeric_vals <- list(1, 2, 3, 4, 5)

doubled_vals <- lapply(numeric_vals, function(x) x * 2)

cat("\nDoubled Values:\n")
print(doubled_vals)

# ---------------------------------------------------------------------------
# 10. NESTED LISTS
# ---------------------------------------------------------------------------
# Access a deep element in a nested list
cat("\nLanguage 2 from nested languages:\n")
print(mylist$languages[[2]])

# ---------------------------------------------------------------------------
# 11. MERGING OR APPENDING
# ---------------------------------------------------------------------------
list1 <- list(foo = 1, bar = 2)
list2 <- list(baz = 3)

merged <- c(list1, list2)

cat("\nMerged List:\n")
print(merged)

# ---------------------------------------------------------------------------
# 12. SORTING (Using sapply to extract and then order)
# ---------------------------------------------------------------------------
# Sort a list of numbers
unsorted <- list(5, 2, 9, 1, 4)

sorted_vals <- sort(unlist(unsorted))
cat("\nSorted Values:\n")
print(sorted_vals)

# ---------------------------------------------------------------------------
# 13. FILTERING
# ---------------------------------------------------------------------------
# Filter elements > 2
filtered_vals <- Filter(function(x) x > 2, unsorted)

cat("\nFiltered Values > 2:\n")
print(filtered_vals)

# ---------------------------------------------------------------------------
# 14. SUMMARY
# ---------------------------------------------------------------------------
cat("\nSummary of mylist:\n")
summary(mylist)

# ---------------------------------------------------------------------------
# 15. OTHER USEFUL FUNCTIONS
# ---------------------------------------------------------------------------
# Check if it's a list
cat("\nIs mylist a list?:")
print(is.list(mylist))

# Combine into a data frame (list elements must be of equal length!)
df <- as.data.frame(list(names = c("Mike", "Charlie"),
                         age = c(30, 35),
                         score = c(90, 95)))
cat("\nConverted to Data Frame:\n")
print(df)

# ---------------------------------------------------------------------------
# END OF COMPREHENSIVE LIST CHEAT SHEET
# ---------------------------------------------------------------------------
