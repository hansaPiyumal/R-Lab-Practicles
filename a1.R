shoesize<-c(4,7,7.5,9,9.5,10.5,9,10,11,11.5)
height<-c(62,64,66,68,68,69,69,70,71,72)
plot(shoesize,height)
#there is linear relationship between above 2
cor(shoesize,height,method = "pearson")
cor.test(shoesize,height,method = "pearson")

## h0- correlation=0,h1-correlation !=0
##p-value < 0.05,we reject h0
##we have enough evidence to say that there exist a correlation
##between shoesize and height
lrmodel<-lm(height~shoesize)
summary(lrmodel)
##height=55.9276+1.3452*shoesize
##h0-beta1=0,h1-beta !=0
##p-value < 0.05,we reject h0
## we have enough evidence to say that the height 
## can be predicted
##using shoe size
confint(lrmodel)
new_val<-data.frame(shoesize=8)
predicted_val<-predict(lrmodel,new_val,type = "response",interval ="prediction")
predicted_val