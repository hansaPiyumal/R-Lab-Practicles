dataset3<-read.csv("Customer.csv")
View(dataset3)
plot(dataset3$FrequencyofSMS,dataset3$CustomerValue)

reg_model3<-lm(dataset3$CustomerValue~dataset3$CallFailure+
                 dataset3$SubscriptionLength+dataset3$SecondsofUse+
                 dataset3$Frequencyofuse+dataset3$FrequencyofSMS
               +dataset3$DistinctCalledNumbers+
                 dataset3$AgeGroup+dataset3$Age)
summary(reg_model3)