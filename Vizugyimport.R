library(readxl)
## a /Csap\,\ napi\ \(2003-2025\)\ -\ Erdőmente\,\ Ant\,\ Szeregyháza\,\ Sarkad-Malomfok\,\ Sarkad-Sitka.xlsx
## átnevezve CsapNapiVizugy.xlsx
as.data.frame(read_excel("CsapNapiVizugy.xlsx", "2003"))
