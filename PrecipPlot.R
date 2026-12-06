PrecipObjectsAkt <- ls(patt = "P[0-9]")
PrecipObjects <- data.frame(
    StationData = c("P66522.xts", "P66523.xts", "P66613.xts", "P67113.xts", "P67203.xts", "P67207.xts"
                    ),
    StationName = c("Békéscsaba repülőtér", "Békéscsaba VI. kerület", "Sarkad Malomfok", "Elek", "Gyulavári", "Gyula Máriafalva")

)
pdf(paper = "a4r", width = 0, height = 0)
par(xaxs = "i", yaxs = "i", las = 1, lend = 1, mar = c(3.1,4.1,4.1,4.1), oma = c(0,0,1.5,0))
for(PrecipObject in PrecipObjects$StationData) {
    actual.xts <- get(PrecipObject)
    actualStation <- PrecipObjects[PrecipObjects$StationData == PrecipObject,
                                   "StationName"]
    if(any(names(actual.xts) == "t")) {
        plot.zoo(actual.xts[, "t"], main = "", col = "#ef8a62",
                 xlab = "", ylab = "", yaxt = "n", xaxt = "n",
                 ylim = c(-15,125)
                 )
        axis(4, at = c(-10,0,10,20,30))
        mtext("Hőmérséklet [°C]", side = 4, line = 3, at = 10, las = 0)
        par(new = TRUE)
        plot.zoo(actual.xts[, "rau"], type = "h", main = actualStation, col = "#67a9cf",
                 xlab = "", ylab = "", xaxt = "n", yaxt = "n",
                 ylim = c(140,0)
                 )
        axis(2, at = c(0,20,40,60))
        mtext("Csapadék [mm/nap]", side = 2, line = 3, at = 30, las = 0)
    } else {
        plot.zoo(actual.xts, type = "h", main = actualStation, col = "#67a9cf",
                 xlab = "", ylab = "Csapadék [mm/nap]",
                 ylim = c(120,0),
                 xaxt = "n"
                 )
    }
    IndexTimeStart <- index(actual.xts)[1]
    IndexTimeEnd <- tail(index(actual.xts),1)
    StartYear <- as.numeric(format(IndexTimeStart, "%Y"))
    EndYear <- as.numeric(format(IndexTimeEnd, "%Y"))
    Years <- StartYear:EndYear
    axis.Date(1, at = as.Date(paste0(Years, "-01-01")), labels = FALSE)
    axis.Date(1, at = as.Date(paste0(Years, "-07-02")), format = "%Y", tck = 0)
    DateInterval <- paste(c(IndexTimeStart, IndexTimeEnd), collapse = " - ")
    mtext(DateInterval, line = 1, at = as.Date("2026-09-01"), adj = 1)
    ## Napi húsz max
    if(any(names(actual.xts) == "t")) {
        MaxHelye <- order(as.numeric(actual.xts$rau), decreasing = TRUE, na.last = NA)[1:20]
    } else {
    MaxHelye <- order(as.numeric(actual.xts), decreasing = TRUE, na.last = NA)[1:20]
    }
    ## Az húsz max kiválogatása
    Top20 <- data.frame(
        time = index(actual.xts)[MaxHelye],
        value = as.numeric(actual.xts)[MaxHelye]
    )
    text(Top20$time, Top20$value, labels = Top20$value, adj = 0, cex = 0.8)
    ## Kis ábra éves összegek
    par(new = TRUE, mar = c(3.1, 4.1,0,0), cex = 0.75)
    if(any(names(actual.xts) == "t")) {
        par(fig = c(0.505, 0.92, 0.325, 0.535))
        PrecipYearly <- apply.yearly(actual.xts$r, sum)
    } else {
        par(fig = c(0.505, 0.92, 0.1, 0.31))
        PrecipYearly <- apply.yearly(actual.xts, sum)
    }
    barplot(zoo(coredata(PrecipYearly), Years) , col = "lightblue",
            ylim = c(0, 1000),
            ylab = "[mm/év]", xlab = "")
    par(fig = c(0, 1, 0, 1), mar = c(3.1,4.1,4.1,4.1), cex = 1)
}
dev.off()

## Sarkad-Malomfok szövegbe
png("SarkadMalom.png", width=16, height = 7, units = "cm", res = 300, pointsize = 9)
par(xaxs = "i", yaxs = "i", las = 1, lend = 1, mar = c(1.6,4.1,0.6,4.1))
PrecipObject <- "P66613.xts"
actual.xts <- get(PrecipObject)
actualStation <- PrecipObjects[PrecipObjects$StationData == PrecipObject,
                               "StationName"]
plot.zoo(actual.xts[, "t"], main = "", col = "#ef8a62",
         xlab = "", ylab = "", yaxt = "n", xaxt = "n",
         ylim = c(-15,95)
         )
axis(4, at = c(-10,0,10,20,30))
mtext("Hőmérséklet [°C]", side = 4, line = 3, at = 10, las = 0)
par(new = TRUE)
plot.zoo(actual.xts[, "rau"], type = "h", main = "", col = "#67a9cf",
         xlab = "", ylab = "", xaxt = "n", yaxt = "n",
         ylim = c(100,0)
         )
axis(2, at = c(0,20,40,60))
mtext("Csapadék [mm/nap]", side = 2, line = 3, at = 30, las = 0)
IndexTimeStart <- index(actual.xts)[1]
IndexTimeEnd <- tail(index(actual.xts),1)
StartYear <- as.numeric(format(IndexTimeStart, "%Y"))
EndYear <- as.numeric(format(IndexTimeEnd, "%Y"))
Years <- StartYear:EndYear
TickWithFirst <- as.Date(paste0(Years, "-01-01"))
TickWithFirst[1] <- TickWithFirst[1]+1
axis.Date(1, at = TickWithFirst, labels = FALSE)
axis.Date(1, at = as.Date(paste0(Years, "-07-02")), format = "%Y", tck = 0,
          cex.axis = 0.85, mgp = c(2,0.25,0))
DateInterval <- paste(c(IndexTimeStart, IndexTimeEnd), collapse = " - ")
dev.off()
