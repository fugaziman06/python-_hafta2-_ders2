clc
clear
mu=100; sd=3; n=10; tekrar=1000; alfa=0.05; s=0;

for i=1:tekrar
    x=normrnd(mu,sd,1,n);
    LRT(i)=(mean(x)-mu)/(sd/sqrt(n));
end
hist(LRT,50)
mean(LRT)
var(LRT)