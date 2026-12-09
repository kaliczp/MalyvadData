library(xts)
source("HydroYear.R")

MStation <- "Szeged"
MStationNum <- 58116

zipfilenames <- c(HistCsap = paste0("r_h_", MStation, "_18702025.csv.zip"),
                  HistTemp = paste0("t_h_", MStation, "_18702025.csv.zip"),
                  Akt = paste0("HABP_1D_", MStationNum, "_akt.zip")
                  )

## Common URLs
HistURL <- "https://odp.met.hu/climate/homogenized_data/station_data_series/"
HistURLMid <- c(Prec = "from_1870/precipitation_sum/", Temp = "from_1870/mean_temperature/")
AktURL <- "https://odp.met.hu/climate/observations_hungary/daily/recent/"

urls <- paste0(paste0(HistURL, HistURLMid["Prec"],
                      zipfilenames["HistCsap"]))
urls <- c(urls, paste0(paste0(HistURL, HistURLMid["Temp"],
                              zipfilenames["HistTemp"])))
urls <- c(urls, paste0("https://odp.met.hu/climate/observations_hungary/daily/recent/HABP_1D_",
                       MStationNum,
                       "_akt.zip"))
names(urls) <- c("HistCsap", "HistTemp", "Akt")

## If not downloaded
if(!any(dir(patt="zip") == zipfilenames["HistCsap"])) {
    download.file(urls["HistCsap"], zipfilenames["HistCsap"], mode = "wb")
}
if(!any(dir(patt="zip") == zipfilenames["HistTemp"])) {
    download.file(urls["HistTemp"], zipfilenames["HistTemp"], mode = "wb")
}
if(!any(dir(patt="zip") == zipfilenames["Akt"])) {
    download.file(urls["Akt"], zipfilenames["Akt"], mode = "wb")
}

for(nrzipfilename in 1:length(zipfilenames)) {
    zipfilename <- zipfilenames[nrzipfilename]
csvfile <- unzip(zipfilename, list = TRUE)$Name
unzip(zipfilename, exdir = tempdir())
adat <- read.table(file.path(tempdir(), csvfile), sep = ";", head = TRUE)
    finalobjectname <- paste0(MStation, names(zipfilenames)[nrzipfilename], ".xts")
    if(nrzipfilename < 3) {
        OnlyData <- adat[, -1]
        OnlyData <- OnlyData[, -ncol(OnlyData)]
    } else {
        OnlyData <- adat[, c("rau", "t")]
    }
    assign(finalobjectname, xts(OnlyData, as.Date(as.character(adat$Time), format = "%Y%m%d")))
}

SzegedHist.xts <- cbind(SzegedHistCsap.xts, SzegedHistTemp.xts)
names(SzegedHist.xts) <- c("rau", "t")
SzegedFull.xts <- rbind(SzegedHist.xts, SzegedAkt.xts)

## Hidrológiai évre
annual_hydro <- HydYearUntilNow(SzegedFull.xts$rau, "10-31")
## Cimkék előállítása
FiveYearLabel <- paste0(annual_hydro$HY-1,"–",substring(annual_hydro$HY,3))
IsFiveYear <- (annual_hydro$HY-1) %% 5 == 0
IsFiveYear[1] <- TRUE
FiveYearsOnly <- ifelse(IsFiveYear, FiveYearLabel, "")
## Barplot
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

## Éves összegek
yearlyPrec <- apply.yearly(SzegedFull.xts$rau, sum)
YearsForPrec <- as.numeric(format(index(yearlyPrec), "%Y"))
IsFiveYear <- YearsForPrec %% 5 == 0
FiveYearsForPrec <- ifelse(IsFiveYear, YearsForPrec, "")
bp <- barplot(yearlyPrec$rau, main = "Szeged", col = "lightblue", xaxs = "i",
              ylab = "Csapadék [mm]",
              axisnames = FALSE
              )
axis(1, at = bp[!FiveYearsForPrec == ""], labels = YearsForPrec[!FiveYearsForPrec == ""],
     las = 2,
     mgp = c(3, 0, 0), lwd = 0)


### Hőmérséklet
SzegedIndex <- as.numeric(index(SzegedFull.xts))
fit <- loess(coredata(SzegedFull.xts$t) ~ SzegedIndex, span = 0.3)
SzegedTrend <- predict(fit)

plot(SzegedIndex, coredata(SzegedFull.xts$t), type = "l", xaxs = "i")
lines(SzegedIndex, SzegedTrend, col = 2, lwd = 4)

## Zooként a dátummal
plot.zoo(SzegedFull.xts$t, main = "", xaxs = "i", xlab = "", ylab = "Hőmérséklet [°C]")
axis(2,at = 10.9, tck=1, lab = FALSE, col= "blue")
lines(zoo(SzegedTrend, index(SzegedFull.xts)), col = 2, lwd = 4)
