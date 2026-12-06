## Mozgó szórás
sd5  <- rollapply(SzegedFull.xts$rau, 5*365, sd, align = "center", fill = NA)
sd7  <- rollapply(SzegedFull.xts$rau, 7*365, sd, align = "center", fill = NA)
sd11 <- rollapply(SzegedFull.xts$rau, 11*365, sd, align = "center", fill = NA)

plot(sd5,
     xlab = "Év",
     ylab = "Mozgó szórás",
     main = "7 éves mozgó szórás")

## Éves összegek
AllPrecipYearly.xts <- apply.yearly(AllPrec.xts, function(x){colSums(x, na.rm = TRUE)})
AllPrecipYearly.xts[AllPrecipYearly.xts == 0] <- NA

## 2021 előtti átlagok
Atlag2021elott <- as.data.frame((colMeans(coredata(AllPrecipYearly.xts['/2020']), na.rm = TRUE)))
Atlag2021elott
colMeans(Atlag2021elott, na.rm = TRUE)

## 2021-től
Tabla2021tol <- t(as.data.frame(AllPrecipYearly.xts['2021/']))
colnames(Tabla2021tol) <- 2021:2026
Tabla2021tol
