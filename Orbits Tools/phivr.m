function res = phivr(n, t)

res = n*[3*sin(n*t) 0 0;
       6*(cos(n*t) - 1) 0 0;
       0 0 -sin(n*t)];