numberOfHoerses<-c(7,6,7,6,12,11,3,5,10,12,12,6,7,5,10,8,9,4,9)
winingPrice<-c(7.4,3.2,12.2,3.8,8.00,6.80,4.00,2.60,49.40,70.00,7.4,5.6,19.40,2.40,5.40,5.20,47.40,5.60,9.00)
lrmodel3<-lm(winingPrice ~ numberOfHoerses)
summary(lrmodel3)
## winning price= -10.637+3.201*number of horses
##h0=beta1=0 h1-beta1!=0
##pvalue<0.05
##reject h0

new_val2<-data.frame(numberOfHoerses=6)
predicted_val2<-predict(lrmodel3,new_val2,type = "response",interval ="prediction")
predicted_val2


### 4))
fat<-c(18,13,39,7,28,27,30,8,9,10,11,12,13)
calories<-c(368,388,640,290,510,560,530,410,222,398,340,640,285)
lrmodel4<-lm(calories~fat)
summary(lrmodel4)
#calories=268.049+9.317*fat
## h0-beta1=0 h1-beta1!=0
##pvalue<0.05 reject h0
summary(lrmodel4)$coefficients[2,2]
confint(lrmodel4)
anova(lrmodel4)
confint(lrmodel4,"fat")
new_val3<-data.frame(fat=12)
predicted_val3<-predict(lrmodel4,new_val3,type = "response",interval = "prediction")
predicted_val3
new_val5<-data.frame(fat=15)
predicted_val4=predict(lrmodel4,new_val5,interval = "prediction",level = 0.95)
predicted_val4
