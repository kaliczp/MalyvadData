library(xts)
allzipfiles <- dir(patt="zip")
IsActual <- grep("akt", allzipfiles)

zipfiles <- allzipfiles[-IsActual]
for (zipfile in zipfiles) {
    ## Fájl név kinyerése
    csvfile <- unzip(zipfile, list = TRUE)$Name
    ## Kicsomagolás átmeneti könyvtárba
    unzip(zipfile, exdir = tempdir())
    ## Adatsor kibontása
    adat <- read.table(file.path(tempdir(), csvfile), sep = ";", head = TRUE)
    ## Végső objektumnév legyártása a zipfájl nevéből
    finalobjectname <- paste0("P", adat[1, "StationNumber"], ".xts")
    ## Idősor
    if(any(names(adat) == "t")) {
        assign(finalobjectname, xts(adat[,c("rau","t")] ,as.Date(as.character(adat$Time), format = "%Y%m%d")))
    } else {
        assign(finalobjectname, xts(adat$r ,as.Date(as.character(adat$Time), format = "%Y%m%d")))
    }
}

zipfiles <- allzipfiles[IsActual]
for (zipfile in zipfiles) {
    ## Fájl név kinyerése
    csvfile <- unzip(zipfile, list = TRUE)$Name
    ## Kicsomagolás átmeneti könyvtárba
    unzip(zipfile, exdir = tempdir())
    ## Adatsor kibontása
    adat <- read.table(file.path(tempdir(), csvfile), sep = ";", head = TRUE)
    ## Végső objektumnév legyártása a zipfájl nevéből
    finalobjectname <- paste0("P", adat[1, "StationNumber"], ".xts")
    ## Idősor
    if(any(names(adat) == "t")) {
        assign(finalobjectname, c(get(finalobjectname), xts(adat[,c("rau","t")] ,as.Date(as.character(adat$Time), format = "%Y%m%d"))))
    } else {
        assign(finalobjectname, c(get(finalobjectname), xts(adat$r ,as.Date(as.character(adat$Time), format = "%Y%m%d"))))
    }
}


## Adathiány kezelése
P67113.xts[P67113.xts < -990] <- NA
P66613.xts[P66613.xts < -990] <- NA
P67207.xts <- P67207.xts$rau # Nincs hőmérséklet
oriP66522.xts <- P66522.xts # mentés
P66522.xts <- P66522.xts['2020-01-01/'] # Előző évből csak december vége van
oriP67113.xts <- P67113.xts # mentés
P67113.xts <- oriP67113.xts['2015/'] # 2014-ben egy fél hónap okt/nov hiányzik

## Order and name by station ID
AllPrec.xts <- merge(P66522.xts[, "rau"], P66523.xts, P66613.xts[,"rau"], P67113.xts[,"rau"], P67203.xts, P67207.xts[,"rau"])
names(AllPrec.xts) <- c("P66522.xts", "P66523.xts", "P66613.xts", "P67113.xts", "P67203.xts", "P67207.xts")
## Station names
names(AllPrec.xts) <- c("Békéscsaba repülőtér", "Békéscsaba VI. kerület", "Sarkad Malomfok", "Elek", "Gyulavári", "Gyula Máriafalva")

AllPrec.df <- data.frame(
    time = index(AllPrec.xts),
    coredata(AllPrec.xts)
)
write.csv2(AllPrec.df, "KörnyezőÁllomások.csv", na = "", row.names = FALSE)
