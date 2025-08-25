function res = phirv(n, t)

res = 1/n*[sin(n*t) 2*(1-cos(n*t)) 0;
       2*(cos(n*t) - 1) 4*sin(n*t)-3*n*t 0;
       0 0 sin(n*t)];