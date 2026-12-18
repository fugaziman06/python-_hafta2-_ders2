%merkezi parametre tahmini
%standart sapma
%hata kareler ortalaması tahmin edicisi
tekrar=10000
n=1000
L=10 %merkezi parametre
for i=1:tekrar
  x= exprnd(L,1,n);


  v1(i)=median(x);
  v2(i)=trimmean(x,20);
  v3(i)=mean(x);

 
 MSEmed(i)=(v1(i)-L)^2;
 MSEtrim(i)=(v2(i)-L)^2;
 MSEornort(i)=(v3(i)-L)^2;
end
MSEmedian=mean(MSEmed)
MSEtrimmed=mean(MSEtrim)
MSEmean=mean(MSEornort)