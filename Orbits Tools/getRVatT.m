function [r, v] = getRVatT(COE, t, mu)

h = COE(1);          %km^2/s
e = COE(2);         %no units
OMEGA = COE(3);     %rad
i = COE(4);         %rad
omega = COE(5);     %rad

M = mu^2/h^3*(1-e^2)^(3/2)*t;
Ek = 1;

E = kepler_E(M, e, Ek, 1e-8);

th = 2*atan(sqrt((1+e)/(1-e))*tan(E/2));

COE(6) = th;

[r, v] = coe2rv(COE);