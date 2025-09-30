randu_scaled <- read.csv("randu_numbers.csv")[[1]]

triples <- cbind(
  randu_scaled[1:(length(randu_scaled) - 2)],
  randu_scaled[2:(length(randu_scaled) - 1)],
  randu_scaled[3:length(randu_scaled)]
)

write.table(triples, file = "randu_triples.csv", row.names = FALSE, col.names = FALSE)
