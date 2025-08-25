function [h1,h2]=drawangle(fig,x0,y0,theta,r,anglabel,theta0)

if(nargin < 7)
  theta0=0;
end

thetas=linspace(theta0,theta0+theta,201);
xang=x0+r*cos(thetas);
yang=y0+r*sin(thetas);

xstr=x0+1.1*r*cos(theta0+theta/2);
ystr=y0+1.1*r*sin(theta0+theta/2);

figure(fig)
hold on;
h1=plot(xang,yang);
h2=text(xstr,ystr,anglabel);
hold off;


