##########################################
# R STATISTICS ANALYSIS – FULL CHEAT SHEET
# Covers: Descriptive Stats, Hypothesis Tests,
# Correlation, ANOVA, Regression, Distributions
##########################################

cat("\n=== 1) SAMPLE DATA ===\n")
data <- c(12, 15, 14, 10, 18, 20, 22)
cat("Data:", data, "\n\n")

##########################################
# 2) DESCRIPTIVE STATISTICS
##########################################
cat("=== 2) DESCRIPTIVE STATISTICS ===\n")
cat("Mean:", mean(data), "\n")
cat("Median:", median(data), "\n")
cat("Variance:", var(data), "\n")
cat("SD:", sd(data), "\n")
cat("Range:", range(data), "\n")
cat("Min:", min(data), "\n")
cat("Max:", max(data), "\n")
cat("Sum:", sum(data), "\n")
cat("Length:", length(data), "\n")
cat("Quantiles:\n")
print(quantile(data))
cat(quantile(data))
cat("IQR:", IQR(data), "\n\n")

cat("Summary:\n")
print(summary(data))
cat("Five-number summary:\n")
print(fivenum(data))
cat("\n")

##########################################
# 3) FREQUENCY TABLE
##########################################
cat("=== 3) FREQUENCY TABLE ===\n")
print(table(data))
cat("Relative Frequency:\n")
print(prop.table(table(data)))
cat("\n")

##########################################
# 4) SHAPE MEASURES (skewness, kurtosis)
##########################################
cat("=== 4) SKEWNESS & KURTOSIS ===\n")
cat("Skewness:", skewness(data), "\n")
cat("Kurtosis:", kurtosis(data), "\n\n")

##########################################
# 5) CORRELATION & COVARIANCE
##########################################
cat("=== 5) CORRELATION & COVARIANCE ===\n")
x <- c(10, 20, 30, 40, 50)
y <- c(5, 10, 15, 20, 25)
cat("cor(x,y):", cor(x, y), "\n")
cat("cov(x,y):", cov(x, y), "\n")
cat("Correlation test:\n")
print(cor.test(x, y))
cat("\n")

##########################################
# 6) PROBABILITY DISTRIBUTIONS
##########################################
cat("=== 6) PROBABILITY DISTRIBUTIONS ===\n")
cat("Normal Dist:\n")
cat("dnorm(0):", dnorm(0), "\n")
cat("pnorm(1.96):", pnorm(1.96), "\n")
cat("qnorm(0.975):", qnorm(0.975), "\n")
cat("Random Normals:", rnorm(5, mean=0, sd=1), "\n\n")

cat("Binomial Dist:\n")
cat("dbinom(2,10,0.5):", dbinom(2,10,0.5), "\n")
cat("pbinom(2,10,0.5):", pbinom(2,10,0.5), "\n")
cat("rbinom(5,10,0.5):", rbinom(5,10,0.5), "\n\n")

cat("Poisson Dist:\n")
cat("dpois(3, lambda=4):", dpois(3,4), "\n\n")

##########################################
# 7) HYPOTHESIS TESTING
##########################################
cat("=== 7) HYPOTHESIS TESTING ===\n")
cat("One-sample t-test (mu=15):\n")
print(t.test(data, mu=15))

x1 <- c(12,14,15,16,18)
y1 <- c(10,11,13,14,17)
cat("\nTwo-sample t-test:\n")
print(t.test(x1, y1, alternative="two.sided"))

cat("\nPaired t-test:\n")
print(t.test(x1, y1, paired=TRUE))

cat("\nVariance F-test:\n")
print(var.test(x1, y1))

cat("\nChi-square test:\n")
observed <- c(50, 30, 20)
expected <- c(40, 40, 20)
print(chisq.test(x=observed, p=expected/sum(expected)))
cat("\n")

##########################################
# 8) ANOVA
##########################################
cat("=== 8) ANOVA ===\n")
group <- factor(c(rep("A",5), rep("B",5), rep("C",5)))
values <- c(6,7,8,6,7, 8,9,7,8,10, 9,8,10,9,11)
anova_result <- aov(values ~ group)
print(summary(anova_result))
cat("\n")

##########################################
# 9) REGRESSION ANALYSIS
##########################################
cat("=== 9) REGRESSION ANALYSIS ===\n")
x <- c(1,2,3,4,5)
y <- c(2,4,5,4,5)
model <- lm(y ~ x)
print(summary(model))
cat("Predictions for x=6,7:\n")
print(predict(model, data.frame(x=c(6,7))))
cat("\n")

##########################################
# 10) NORMALITY TEST
##########################################
cat("=== 10) NORMALITY TEST ===\n")
print(shapiro.test(data))
cat("\n")

##########################################
# 11) VISUALIZATIONS
##########################################
cat("=== 11) VISUALIZATIONS ===\n")
par(mfrow=c(2,2))
hist(data, main="Histogram", col="lightblue")
boxplot(data, main="Boxplot")
plot(x, y, main="Scatterplot")
qqnorm(data); qqline(data, col="red")

##########################################
# 12) CONFIDENCE INTERVAL
##########################################
cat("\n=== 12) CONFIDENCE INTERVAL ===\n")
print(t.test(data, conf.level=0.95))
cat("\nALL DONE!\n")
