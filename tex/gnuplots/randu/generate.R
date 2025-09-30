a <- 65539
m <- 2^31
n <- 10000
seed <- 1

randu_nums <- numeric(n)
randu_nums[1] <- seed

for (i in 2:n) {
  randu_nums[i] <- (a * randu_nums[i - 1]) %% m
}

randu_scaled <- randu_nums / m

write.csv(randu_scaled, file = "randu_numbers.csv", row.names = FALSE)
