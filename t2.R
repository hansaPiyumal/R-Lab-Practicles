birth<-read.csv("births.csv")
View(birth)


head(birth)
birthTimeSeries<-ts(birth,frequency = 12,start=1996)
birthTimeSeries

plot.ts(birthTimeSeries)

##We can see from this time series that there seems to be 
##seasonal variation in the number of births per month. 

