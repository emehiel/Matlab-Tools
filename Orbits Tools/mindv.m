function dv = mindv(O1, O2)

mu = 398600;

z1p = O1(1);
z1a = O1(2);
z2p = O2(1);
z2a = O2(2);

Re = 6378.157;
r1p = Re + z1p;
r1a = Re + z1a;

r2p = Re + z2p;
r2a = Re + z2a;

e1 = (r1a-r1p)/(r1a+r1p)
e2 = (r2a-r2p)/(r2a+r2p)
et = (r2a-r1p)/(r2a+r1p)

hO1 = sqrt(mu*r1p*(1+e1));
hOt = sqrt(mu*r1p*(1+et));
hO2 = sqrt(mu*r2a*(1-e2));

vO1p = hO1/r1p
vOtp = hOt/r1p
dv1 = vOtp - vO1p;

vO2a = hO2/r2a
vOta = hOt/r2a
dv2 = vO2a - vOta;

dv = abs(dv1) + abs(dv2);