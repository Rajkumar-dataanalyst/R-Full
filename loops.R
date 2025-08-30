# ---------------------------------------------------------------------------
# COMPREHENSIVE FOR LOOP AND WHILE LOOP IN R
# ---------------------------------------------------------------------------
  
# FOR LOOP
# ---------------------------------------------------------------------------
# A for loop executes a block of code a specified number of times.

# Example 1: Printing numbers from 1 to 5
for (i in 1:5) {
  cat("For Loop - Number is :", i, "\n")
}

# Example 2: Loop through a vector of names
names <- c("Alice", "Charlie", "David")
for (name in names) {
  cat("For Loop - Hello", name, "!\n")
}

# Example 3: Loop through a list of elements
mylist <- list(10, "apple", TRUE)
for (item in mylist) {
  cat("For Loop - Item :", item, "\n")
}

# ---------------------------------------------------------------------------
# WHILE LOOP
# ---------------------------------------------------------------------------
# A while loop executes a block of code as long as a condition is true.

# Example 1: Printing numbers from 1 to 5
counter <- 1
while (counter <= 5) {
  cat("While Loop - Number is :", counter, "\n")
  counter <- counter + 1
}

# Example 2: Loop until a condition is false
total <- 0
i <- 1
while (total < 10) {
  total <- total + i
  cat("While Loop - total is now :", total, "\n")
  i <- i + 1
}

# ---------------------------------------------------------------------------
# Summary:
# - for loop: when you know in advance how many times you want to iterate.
# - while loop: when you want to continue until a condition becomes false.
# ---------------------------------------------------------------------------
