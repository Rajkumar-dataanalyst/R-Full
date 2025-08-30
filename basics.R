#############################################
# R BASICS – ONE SCRIPT CHEAT SHEET
# Covers: print, assignments, data types,
# conversions, if/else, for/while/repeat loops
#############################################

cat("=== 1) PRINTING OUTPUT ===\n")
print("Hello, world (via print)")
cat("Hello,", "world", "(via cat)\n\n")

cat("=== 2) ASSIGNMENTS (LEFT/RIGHT/=) ===\n")
x <- 10          # left assignment (idiomatic in R)
20 -> y          # right assignment
z = 30           # equals also works
cat("x <- 10  -> x =", x, "\n")
cat("20 -> y  -> y =", y, "\n")
cat("z = 30   -> z =", z, "\n\n")

cat("=== 3) DATA TYPES ===\n")
num  <- 42.5                 # numeric (double)
int  <- 42L                  # integer (note the L)
chr  <- "R language"         # character
lgc  <- TRUE                 # logical
cplx <- 3 + 2i               # complex
rawv <- charToRaw("R")       # raw

values <- list(num=num, int=int, chr=chr, lgc=lgc, cplx=cplx, rawv=rawv)
for (nm in names(values)) {
  v <- values[[nm]]
  cat(sprintf("%-4s -> class: %-10s typeof: %-10s value: ", nm, class(v), typeof(v)))
  print(v)
}
cat("\n")

cat("=== 4) TYPE CHECK HELPERS ===\n")
cat("is.numeric(num):", is.numeric(num), "\n")
cat("is.integer(int):", is.integer(int), "\n")
cat("is.character(chr):", is.character(chr), "\n")
cat("is.logical(lgc):", is.logical(lgc), "\n\n")

cat("=== 5) DATA TYPE CONVERSION (as.*) ===\n")
cat("as.numeric('123')  ->", as.numeric("123"), "\n")
cat("as.character(123)  ->", as.character(123), "\n")
cat("as.logical(1)      ->", as.logical(1), "\n")     # 1 -> TRUE, 0 -> FALSE
cat("as.integer(10.7)   ->", as.integer(10.7), "\n")  # truncates to 10
cat("as.complex(5)      ->", as.complex(5), "\n\n")

cat("=== 6) IF / ELSEIF / ELSE ===\n")
x <- -3
if (x > 0) {
  cat("x is Positive\n")
} else if (x == 0) {
  cat("x is Zero\n")
} else {
  cat("x is Negative\n")
}

# Vectorized conditional with ifelse()
v <- -3:3
cat("Vector v:", v, "\n")
cat("ifelse(v >= 0, 'non-negative', 'negative'):\n")
print(ifelse(v >= 0, "non-negative", "negative"))
cat("\n")

cat("=== 7) FOR LOOP ===\n")
cat("Print 1..5 using for-loop:\n")
for (i in 1:5) {
  cat(i, " ")
}
cat("\n")

cat("Sum of 1..5 using for-loop:\n")
s <- 0
for (i in 1:5) s <- s + i
cat("sum =", s, "\n\n")

cat("=== 8) WHILE LOOP ===\n")
count <- 1
cat("While loop counting to 5:\n")
while (count <= 5) {
  cat(count, " ")
  count <- count + 1
}
cat("\n\n")

cat("=== 9) REPEAT LOOP (break to stop) ===\n")
count <- 1
repeat {
  cat(count, " ")
  count <- count + 1
  if (count > 5) break
}
cat("\n\n")

cat("=== 10) COMMON UTILS ===\n")
vec <- c(1, 2, 3, 4, 5)
cat("length(vec):", length(vec), "\n")
cat("sum(vec):", sum(vec), "\n")
cat("mean(vec):", mean(vec), "\n")
cat("min/max(vec):", min(vec), "/", max(vec), "\n\n")

cat("=== 11) BONUS: SIMPLE FUNCTION ===\n")
add_two <- function(n) n + 2
cat("add_two(10) ->", add_two(10), "\n")

cat("\nAll done!\n")
