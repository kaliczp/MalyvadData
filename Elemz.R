## Mozgó szórás
sd5  <- rollapply(SzegedFull.xts$rau, 5*365, sd, align = "center", fill = NA)
sd7  <- rollapply(SzegedFull.xts$rau, 7*365, sd, align = "center", fill = NA)
sd11 <- rollapply(SzegedFull.xts$rau, 11*365, sd, align = "center", fill = NA)

plot(sd5,
     xlab = "Év",
     ylab = "Mozgó szórás",
     main = "7 éves mozgó szórás")
