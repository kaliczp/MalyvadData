## Normal year

png("SzegedCsap.png", width=16, height = 7, units = "cm", res = 300, pointsize = 9)
par(xaxs = "i", yaxs = "i", las = 1, lend = 1, mar = c(2.6,4.1,0.6,0.1))
bp <- barplot(yearlyPrec$rau, main = "", col = "lightblue", xaxs = "i",
              ylab = "Csapadék [mm]",
              axisnames = FALSE
              )
axis(1, at = bp[!FiveYearsForPrec == ""], labels = YearsForPrec[!FiveYearsForPrec == ""],
     las = 2,
     mgp = c(3, 0.6, -0.14), cex = 0.9)
dev.off()


## HydroYear
bp <- barplot(annual_hydro$rau,
              main = "Szeged",
              col = "lightblue", xaxs = "i", yaxs = "i", ylab = "Csapadék [mm]",
              axisnames = FALSE)
## Barplot oszlopok nevei
axis(1, at = bp[!FiveYearsOnly == ""], labels = FiveYearsOnly[!FiveYearsOnly == ""],
     las = 2,
     mgp = c(3, 0, 0), lwd = 0)
axis(2, at=annual_hydro[annual_hydro$HY==2026,"rau"], tck = 1, las = 2, mgp = c(3,0.2,0))
axis(4, at=annual_hydro[annual_hydro$HY==2026,"rau"], tck = 0, las = 2, mgp = c(3,0.1,0))
