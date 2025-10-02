GPA<-c(2.66,2.05,2.07,2.67,1.30,3.00,3.25,2.58,2.36,2.81,3.11,2.56)
missedopointments<-c(3,1,2,0,7,0,2,0,3,1,1,2)


lrmodel<-lm(missedopointments~GPA)
summary(lrmodel)

## missedapontments=8.1200 - 2.4799*GPA
## h0- beta1=0,h1- beta != 0
##pvalue<0.05 we have enough evidence to reject h0
