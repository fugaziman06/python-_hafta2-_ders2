clc
clear
mu=100; sd=3; n=10; tekrar=1000; alfa=0.05; s=0;

for i=1:tekrar
    x=normrnd(mu,sd,1,n);
    LRT(i=(mean(x)-mu)/sd/sqrt(n));
end
LRT=sort(LRT);
k1=LRT(floor(tekrar*alfa/2));
k2=LRT(floor(tekrar*(1-alfa/2)));

mu1=103;
for j=1:rekrar
x=normrnd(mu1,sd,1,n);
LRTj=(mean(x)-mu)/(sd/sqrt(n));

if LRT(j)<=k1 | LRT(j)>=k2
    s=s+1;
end
end