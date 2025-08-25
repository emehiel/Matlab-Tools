function [V2, ierr] = gibbs(r1, r2, r3, mu)

%mu = 398600;
tol = 1e-4;
ierr = 0;

r1n = norm(r1);
r2n = norm(r2);
r3n = norm(r3);

c12 = cross(r1, r2);
c23 = cross(r2, r3);
c31 = cross(r3, r1);

if ( abs(dot(r1, c23)/r1n/norm(c23)) > tol )
    ierr = 1;
end

N = r1n*c23 + r2n*c31 + r3n*c12;

D = c12 + c23 + c31;

S = r1*(r2n-r3n) + r2*(r3n-r1n) + r3*(r1n-r2n);

V2 = sqrt(mu/norm(N)/norm(D))*(cross(D,r2)/r2n + S);