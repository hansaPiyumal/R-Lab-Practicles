datase<-read.csv("Kings.csv")
View(datase)


head(datase)
datasetimeseries<-ts(datase,frequency=1,start = 1946)
datasetimeseries


plot.ts(datasetimeseries)
##we can observe random fluctuations in the data and no seasonal variations 
## is present in the data 


##its not seaosonal
library("TTR")
install.packages("TTR")
smoothed_datasetimeseries_3<-SMA(datasetimeseries,3)
plot.ts(smoothed_datasetimeseries_3)


smoothed_datasetimeseries_8<-SMA(datasetimeseries,8)
plot.ts(smoothed_datasetimeseries_8)