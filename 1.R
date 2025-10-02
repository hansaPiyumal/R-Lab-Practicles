View(iris)
dim(iris)
iris.vers=subset(iris,iris$Species=="versicolor")
iris.vers
sepal.dif=iris.vers$Sepal.length-iris.vers$Sepal.width
sepal.dif
iris.vers=data.frame(iris.vers,Sepal.dif)
iris.verse