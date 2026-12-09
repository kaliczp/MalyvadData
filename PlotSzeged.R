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
png("SzegedHidro.png", width=16, height = 7.5, units = "cm", res = 300, pointsize = 9)
par(xaxs = "i", yaxs = "i", las = 1, lend = 1, mar = c(3.8,4.1,0.6,1.8))
bp <- barplot(annual_hydro$rau,
              main = "",
              col = "lightblue", xaxs = "i", yaxs = "i", ylab = "Csapadék [mm]",
              axisnames = FALSE)
## Barplot oszlopok nevei
axis(1, at = bp[!FiveYearsOnly == ""], labels = FiveYearsOnly[!FiveYearsOnly == ""],
     las = 2,
     mgp = c(3, 0.6, -0.14), cex.axis = 0.9)
axis(2, at=annual_hydro[annual_hydro$HY==2026,"rau"], tck = 1, las = 2, mgp = c(3,0.2,0), cex.axis = 0.8)
axis(4, at=annual_hydro[annual_hydro$HY==2026,"rau"], tck = 0, las = 2, mgp = c(3,0.1,0), cex.axis = 0.8)
dev.off()

## Hőmérséklet
png("SzegedHom.png", width=16, height = 7, units = "cm", res = 300, pointsize = 9)
par(las = 1, mar = c(2.8,4.1,0.6,1.8))
plot.zoo(SzegedFull.xts$t, main = "", xaxs = "i", xlab = "", ylab = "Hőmérséklet [°C]",
         col = "darkgrey")
axis(2,at = 10.9, tck=1, lab = FALSE, col= "blue", lwd = 2, lend = 1)
lines(zoo(SzegedTrend, index(SzegedFull.xts)), col = 2, lwd = 2)
axis(1, at = as.Date(paste0(seq(1870,2026, by = 10), "-01-01")), tcl = -0.3, lab = FALSE)
dev.off()
