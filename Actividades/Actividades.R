## Actividad 1
# Sol Astengo

## Ej 1
1. Se obtiene un vector tipo double
2. Tipo character
3. Tipo character
4. Tipo integer
5. Tipo double

## Ej 2
1. Usando length(x) y length(y) vemos que ambos vectores tiene una longitud de 5.
2. z <- 2*x[1] + 3*x[4] + 5*(y[2]^1/2)
3. sum(y)
   sum((y)^2)
   (sum(y))^2
   sum(y)^x
4. mean(x)
   mean(y)
   median(x)
   median(y)
5. idx <- x==y
sum(x[idx]*y[idx])

## Ej 3
1. lista <- list(1,2,3,4)
2. lista <- list("a")
3. lista <- list("a", "b", "c", "d")
4. lista <- list(TRUE, FALSE, FALSE)
5. lista <- list(1000)
6. lista[[3]]
7. (lista[[1]][3])*8
8. lista[[4]][2]

## Ej 4
1. new_x <- as.factor(x)
2. new_xx <- ordered(new_x, levels = c("excelente", "muy bueno", "bueno", "malo"))
3. relevel(new_x, ref = "excelente")
4. order_x <- factor(x, levels = rev(c("malo", "bueno", "muy bueno", "excelente")), labels = c("e", "mb", "b", "m"))

## Ej 5
1. M <- matrix(1:25, ncol = 5, nrow = 5)
   M <- t(M)
   J <- matrix(1:25, ncol = 5, nrow = 5)
2. M + J
   M*J
   J*M
3. Z <- matrix(data = M, nrow = dim(M)[1]*dim(M)[2])[1:10]
diag(Z%*%t(Z))
   
## Ej 6
1. Sexo <- c("M", "F", "F", "M","M")
   Sexo <- factor(Sexo)
   Color_de_pelo <- list("Rubio", "Castaño", "Negro", "Pelirrojo", "castaño")
   Color_de_pelo <- c("Rubio", "Castaño", "Negro", "Pelirrojo", "castaño")
   Color_de_pelo <- factor(Color_de_pelo)
   Edad <- c(21, 32, 43, 26, 39) 
   Peso <- c(77.5, 63.5, 68.8, 79.2, 75.6)
   df <- data.frame(Sexo, Color_de_pelo, Edad, Peso_en_kg)
2. str(df)
3. altura_cm <- c(173.4, 162.1, 167.3,179.1, 174.2)
   df2 <- cbind(df, altura_cm)
4. adicional <- c("F", "Negro", 28, 53)
   df <- rbind(adicional, df)
5. Se agregó una nueva fila al data frame "df" con los datos que se nos propocionó.
6. which.max(df$Edad)


##Actividad 2

## Ej 1
1. A <- matrix(1:20, ncol = 4, nrow = 5)
B <- matrix(1:8, ncol = 2, nrow = 4)
2. A%*%B
3. C <- matrix(1:8, ncol = 2, nrow = 4)
B*C
4. cbind(t(A),B)

## Ej 2
1. for (i in 1:length(x))
{print (x[i]/y[i])
}
2.  for (i in 1:length(x)) {
    if (x[i] == "-") {x[i] <- NA}
  }
3. for (i in 1:length(y))
   if (y[i] %% 2 != 0) y[i] <- 0
4. i <- 1
   n <- 1
 repeat {
    while(i <= 10000)
    { i <- i * n
    n <- n + 1
    }
    break
 }
Multiplicando de esta forma hasta el numero 8 pasaremos el 10000, con una cantidad de 40320
5.
for (i in 1:length(x))
{print (x/y)} 

for (i in 1:length(x)) {
  if (x[i] == "-") {x <- NA}
}

for (i in 1:length(y))
  if (y[i] %% 2 != 0) y <- 0\

## Ej 3
1. 
miMedia <- function(x) {
              if (class(x) == "numeric") {
                return (sum(x)/length(x)) } 
                 else { 
                    print("El no es numerico")
                 }
     }
all.equal(mean(x), miMedia(x))
2. 
miVarianza<- function(x) {
   res = c()
   if (class(x) == "numeric") {
      for (i in 1:length(x)) {
         res[i] = (x[i]-miMedia(x))^2
      } 
   } else { 
      print("El no es numerico")
   }
   return((sum(res))/(length(x)-1))
}

miVarianza <- function(x) {
   if (class(x) == "numeric") {
      media = miMedia(x)
      
      sum((x-media)^2)/(length(x)-1)
      
   } else {
      stop("El vector no es numerico")
   }
}

##Actividad 3

##Ej 1
y <- c()
for (i in 1:length(x)) {
   if ((x[i]) <= 0) {
      y[i] <- 0
   }
   else { 
      y[i] <- 1 
   }
}

##Ej 2
1.  
i <- 1
n <- 1
repeat {
   while(i <= 10000)
   { i <- i * n
   n <- n + 1
   }
   break
   
2. se rompe :(


#Ej 2
data(Nile)
2.
rng <- function(x) {
   max(x) - min(x)
}
rng(Nile)

3. 
mayor_a <- function(x,d) {
   v <- c()
   for (i in 1:length(x))
      if (x[i] > d) {
         v <- c(v, x[i])
      }
   print(length(v))
} 

4.
n0 <- function(x) {
   v <- c()
   for (i in 1:length(x)) 
      if (x[i] == 0) {
         v <- c(v, x[i])
      }
   print(length(v))
}

## Ej 4
sumar_si <- function(x) {
   suma <- 0
   if (length(x) < 5) {
      suma <- 0
   }
   else {
      for (i in 1:5) {
         suma = suma + x[i]
      }
   }
   print(suma)
}















