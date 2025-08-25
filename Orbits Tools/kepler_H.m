function F = kepler_H(M, e, Fk, tol)

F = Fk;

ratio = 1;

while (abs(ratio) > tol)
    ratio = (e*sinh(F) - F - M)/(e*cosh(F) - 1);
    F = F - ratio;
end