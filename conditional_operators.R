# ---------------------------------------------------------------------------
# COMPREHENSIVE CONDITIONAL OPERATION IN R (ALL IN A SINGLE CODE)
# ---------------------------------------------------------------------------

# 1. If
age <- 18
if (age >= 18) {
  cat("1. You are an adult\n")
}

# 2. If-Else
age <- 15
if (age >= 18) {
  cat("2. You are an adult\n")
} else {
  cat("2. You are a minor\n")
}

# 3. If-Else If-Else
score <- 85
if (score >= 90) {
  cat("3. Grade A\n")
} else if (score >= 80) {
  cat("3. Grade B\n")
} else if (score >= 70) {
  cat("3. Grade C\n")
} else {
  cat("3. Grade F\n")
}

# 4. Nested If
age <- 20
citizen <- TRUE
if (age >= 18) {
  if (citizen) {
    cat("4. Eligible to vote\n")
  } else {
    cat("4. Not a citizen\n")
  }
} else {
  cat("4. Not an adult\n")
}

# 5. Ifelse (Vectorized If-Else)
scores <- c(95, 60, 82, 45, 77)
grades <- ifelse(scores >= 50, "Pass", "Fail")
cat("5. Grades for scores:\n")
print(data.frame(Score=scores, Grade=grades))

# ---------------------------------------------------------------------------
# END OF COMPREHENSIVE CONDITIONAL OPERATION IN R
# ---------------------------------------------------------------------------
