function [R1, R2, V1] = lambert_dtheta(R1, R2, t, theta)

global A
global mu r1 r2

r1 = R1;
r2 = R2;

mu = 398601;

A = sin(theta)*sqrt(r1*r2/(1 - cos(theta)));

z = -100;
while F(z,t) < 0
    z = z + 0.1;
end

tol = 1.e-8;
nmax = 5000;

ratio = 1;
n = 0;
while (abs(ratio) > tol) && (n <= nmax)
    n = n + 1;
    ratio = F(z,t)/dFdz(z);
    z = z - ratio;
end

if n >= nmax
    fprintf('\n\n ** Number of iteration exceeds')
    fprintf(' %g \n\n ', nmax)
end

f = 1 - y(z)/r1;

g = A*sqrt(y(z)/mu);

gdot = 1 - y(z)/r2;

R1 = [r1 0 0];
R2 = r2*[cos(theta) sin(theta) 0];

V1 = 1/g*(R2 - f*R1);


function dum = y(z)

    global r1 r2 A
    dum = r1 + r2 + A*(z*S(z) - 1)/sqrt(C(z));

function dum = F(z, t)

    global mu A
    dum = (y(z)/C(z))^1.5*S(z) + A*sqrt(y(z)) - sqrt(mu)*t;

function dum = dFdz(z)

    global A
    
    if z == 0
        dum = sqrt(2)/40*y(0)^1.5 + A/8*(sqrt(y(0)) + A*sqrt(1/2/y(0)));
    else
        dum = (y(z)/C(z))^1.5*(1/2/z*(C(z) - 3*S(z)/2/C(z))...
            + 3*S(z)^2/4/C(z))...
            + A/8*(3*S(z)/C(z)*sqrt(y(z))...
            + A*sqrt(C(z)/y(z)));
    end

function dum = C(z)
    dum = stumpC(z);

function dum = S(z)
    dum = stumpS(z);