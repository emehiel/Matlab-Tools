function X = kepler_U_Escobal(dt, r, v, a, mu)

a = 1/a;
smu = sqrt(mu);
rdv = dot(r,v);

r0 = norm(r);

X = smu*dt/abs(a);
dX = 1;
epsilon = 1e-8;
n = 0;
while (abs(dX^2/a) > epsilon)
    Z = X^2/a;
    C = 1/2;
    S = 1/6;
    Cold = 0;
    k = 1;
    while (abs(C-Cold) > epsilon)
        Cold = C;
        C = C + (-Z)^k/factorial(2*k+2);
        S = S + (-Z)^k/factorial(2*k+3);
        k = k + 1;
    end
    f = (1-r0/a)*S*X^3 + rdv/smu*C*X^2 + r0*X - smu*dt;
    fp = C*X^2 + rdv/smu*(1-S*Z)*X + r0*(1-C*Z);
    fpp = (1-r0/a)*(1-S*Z)*X + rdv/smu*(1-C*Z);
    d = 2*sqrt(4*fp^2 - 5*f*fpp);
    dX = 5*f/(fp + sign(fp)*d);
    
    X = X - dX;
    n = n + 1;
end