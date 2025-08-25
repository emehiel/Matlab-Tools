function E = kepler_E(M, e, Ek, tol)

delta_Mk = Ek - e*sin(Ek) - M;

while (abs(delta_Mk) > tol)
    delta_Ek = -delta_Mk/(1 - e*cos(Ek));
    
    Ek = Ek + delta_Ek;
    
    delta_Mk = Ek - e*sin(Ek) - M;
    
end

E = Ek;