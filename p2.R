y<-c(9.29,12.67,12.42,0.38,20.77,9.52,2.38,7.46)
x1<-c(1,2,3,4,5,6,7,8)
x2<-c(4,12,16,8,32,24,20,28)
plot(y~x1)
plot(y~x2)
dataset2<-data.frame(y,x1,x2)
plot(dataset2)

reg_model2<-lm(y~x1+x2)
summary(reg_model2)
coefficients(reg_model2)
confint(reg_model2)

