data("mtcars")
plot(mtcars$mpg,mtcars$disp)
plot(mtcars$mpg,mtcars$hp)
plot(mtcars$mpg,mtcars$wt)
dataset<-data.frame(mtcars$mpg,mtcars$disp,mtcars$hp,mtcars$wt)
plot(dataset)


reg_model<-lm(mtcars$mpg~mtcars$disp+mtcars$hp+mtcars$wt)
summary(reg_model)


coefficients(reg_model)
confint(reg_model)

hist(residuals(reg_model))

cor(mtcars$hp,mtcars$wt)
cor(mtcars$hp,mtcars$disp) 
cor(mtcars$disp,mtcars$wt)
summary(reg_model)$r.squared
##There exist milticollinearity among the 
##predictor variables 
##disp and wt have a strong correlation
