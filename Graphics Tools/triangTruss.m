function h = triangTruss(l, w, n)
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

ch = sqrt(w^2 - (w/2)^2)/2;
cw = w/2;

c1 = cylin(.1*w, .1*w, l, 40);
translate(c1, 0, ch, 0);
c2 = cylin(.1*w, .1*w, l, 40);
translate(c2, cw, -ch, 0);
c3 = cylin(.1*w, .1*w, l, 40);
translate(c3, -cw, -ch, 0);

c4 = cylin(.1*w, .1*w, w, 40);
rotate(c4, [0 1 0], 90, [0 0 0]);
translate(c4, -cw, -ch, 0);
c5 = cylin(.1*w, .1*w, w, 40);
rotate(c5, [0 1 0], 90, [0 0 0]);
translate(c5, -cw, -ch, l);

c6 = cylin(.1*w, .1*w, w, 40);
rotate(c6, [0 1 0], 90, [0 0 0]);
rotate(c6, [0 0 1], 60, [0 0 0]);
translate(c6, -cw, -ch, 0);
c7 = cylin(.1*w, .1*w, w, 40);
rotate(c7, [0 1 0], 90, [0 0 0]);
rotate(c7, [0 0 1], 60, [0 0 0]);
translate(c7, -cw, -ch, l);

c8 = cylin(.1*w, .1*w, w, 40);
rotate(c8, [0 1 0], 90, [0 0 0]);
rotate(c8, [0 0 1], -60, [0 0 0]);
translate(c8, 0, ch, 0);
c9 = cylin(.1*w, .1*w, w, 40);
rotate(c9, [0 1 0], 90, [0 0 0]);
rotate(c9, [0 0 1], -60, [0 0 0]);
translate(c9, 0, ch, l);

h = merge(c1, c2, c3, c4, c5, c6, c7, c8, c9);

cmlength = sqrt(w^2 + (l/n)^2);
ang = 90 - 180/pi*atan(l/n/w);

for i = 0:n-1
    m1 = cylin(.1*w, .1*w, cmlength, 40);
    translate(m1, mod(i+1,2)*cw, (-1)^(i+1)*ch, l/n*i);
    rotate(m1, [cos(210*pi/180) sin(210*pi/180) 0], (-1)^i*ang, [mod(i+1,2)*cw, (-1)^(i+1)*ch, l/n*i])

    m2 = cylin(.1*w, .1*w, cmlength, 40);
    translate(m2, -mod(i,2)*cw, (-1)^i*ch, l/n*i);
    rotate(m2, [cos(-30*pi/180) sin(-30*pi/180) 0], (-1)^i*ang, [-mod(i,2)*cw, (-1)^i*ch, l/n*i])

    m3 = cylin(.1*w, .1*w, cmlength, 40);
    translate(m3, (-1)^(i+1)*cw, -ch, l/n*i);
    rotate(m3, [0 ch 0], (-1)^i*ang, [(-1)^(i+1)*cw, -ch, l/n*i])
    
    h = merge(h, m1, m2, m3);
end