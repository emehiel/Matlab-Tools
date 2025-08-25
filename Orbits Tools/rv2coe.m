function coe = rv2coe(R, V, varargin)

if ( (nargin == 3 || nargin == 4) )
    if (~ischar(varargin{1}))
        mu = varargin{1};
    else
        mu = 398600;
    end
else
    mu = 398600;
end

eps = 1e-10;

r = norm(R);
v = norm(V);

vr = dot(R,V)/r;

H = cross(R,V);
h = norm(H);

incl = acos(H(3)/h);

N = cross([0 0 1],H);
n = norm(N);

if n ~= 0
    RA = acos(N(1)/n);
    if N(2) < 0
        RA = 2*pi - RA;
    end
else
    RA = 0;
end

E = 1/mu*((v^2 - mu/r)*R - r*vr*V);
e = norm(E);

if n ~= 0
    if e > eps
        w = acos(dot(N,E)/n/e);
        if E(3) < 0
            w = 2*pi - w;
        end
    else
        w = 0;
    end
else
    w = 0;
end

if e > eps
    TA = acos(dot(E,R)/e/r);
    if vr < 0
        TA = 2*pi - TA;
    end
else
    cp = cross(N,R);
    if cp(3) >= 0
        TA = acos(dot(N,R)/n/r);
    else
        TA = 2*pi - acos(dot(N,R)/n/r);
    end
end

a = h^2/mu/(1 - e^2);

coe = [h e RA incl w TA a];

if (nargin == 3 && ischar(varargin{1})) || (nargin == 4 && ischar(varargin{2}))
    fprintf('\n h  = %g (Km^2/s)', h)
    fprintf('\n e  = %g', e)
    fprintf('\n RA = %g (rad), %g (deg)', RA, RA*180/pi)
    fprintf('\n i  = %g (rad), %g (deg)', incl, incl*180/pi)
    fprintf('\n w  = %g (rad), %g (deg)', w, w*180/pi)
    fprintf('\n TA = %g (rad), %g (deg)', TA, TA*180/pi)
    fprintf('\n a  = %g (Km)', a)
    fprintf('\n\n')
end