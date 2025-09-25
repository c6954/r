pop=rnorm(500, mean = 10, sd = 3)
samp = sample(pop, 50)
sm = mean(samp)
sd = sd(samp)
n = 500

loc = 0.99999999999999
alpha2 = (1 - loc)/2

x = abs(qnorm(alpha2))

val = x * (sd/n**(1/2))

ci1 = sm - val
ci2 = sm + val

print(paste(ci1,ci2))

x = seq(ci1, ci2, by = 0.001)
curve(dnorm(x, sm, sd),from=0,to=20)
lines(rep(ci1, 15),seq(-3,0.19,length = 15))
lines(rep(ci2, 15),seq(-3,0.19,length = 15))




#2



mean <- 8
sigma_ <- 0.5
samples <- 50
xbar <- 7.8
alpha <- 0.01

error_area <- 1-alpha/2
zalph <- qnorm(error_area)
ztest <- (xbar-mean)/(sigma_/samples^0.5)

if (ztest > -zalph && ztest < zalph) cat("Ho is accepted") else cat("Ho is rejected")
