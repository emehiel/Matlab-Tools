function h = drawangle(r1, r2, C, label, varargin)
%
% drawangle(r1, r2, C, label) draws an arc between the two vectors r1 and
% r2 intersecting at C and adds text identifying the angle, label and any
% other line properties
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department
% October 3rd, 2007
%
% TODO:  Resize r1, r2, and C so they are all the smae size

% Used when the two vectors are expressed as arrows
% This assumes the two arrows have the same origin
% t = get(r1, 'type');
% if (strcmp(t, 'patch'))
%     off1 = get(r1, 'userdata');
%     off2 = get(r2, 'userdata');
%     r1 = off1(2:2:6);
%     r2 = off2(2:2:6);
% else
%     line([0 r1(1)]+C(1), [0 r1(2)]+C(2), [0 r1(3)]+C(3), 'color','green')
%     line([0 r2(1)]+C(1), [0 r2(2)]+C(2), [0 r2(3)]+C(3),'color','green')
% end

th = acos(dot(r1/norm(r1), r2/norm(r2)));

if (~isreal(th))
    th = real(th);
end

theta = linspace(0, th, 20);

l = .9*min(norm(r1), norm(r2));

for i = 1:length(theta)
    r(:,i) = l*[cos(theta(i)) sin(theta(i)) 0]';
end

if nargin == 4
    l_u = 1;
    angle = line(r(1,:),r(2,:),r(3,:), 'lineStyle', ':');
elseif ~ischar(varargin{1})
    l_u = varargin{1};
    if length(varargin) > 1
        angle = line(l_u*r(1,:),l_u*r(2,:),l_u*r(3,:), 'lineStyle', ':', varargin{2:end});
    else
        angle = line(l_u*r(1,:),l_u*r(2,:),l_u*r(3,:), 'lineStyle', ':');
    end        
else
    l_u = 1;
    angle = line(r(1,:),r(2,:),r(3,:), 'lineStyle', ':', 'linewidth', 2, varargin{:});
end

p = cross(r1,r2);
N = cross([0 0 1], p);
if (N == [0 0 0])
    N = [1 0 0];
end

if (N(2) >= 0)
    O = acos(N(1)/norm(N))*180/pi;
else
    O = 360 - acos(N(1)/norm(N))*180/pi;
end

if (isnan(O))
    O = 0;
end

i = acos(p(3)/norm(p))*180/pi;
if (isnan(i))
    i = 0;
end

if (r1(3) >= 0)
    o = acos(dot(N/norm(N),r1/norm(r1)))*180/pi;
else
    o = 360 - acos(dot(N,r1)/norm(r1))*180/pi;
end
if (~isreal(o))
    o = real(o);
end

if (isnan(o))
    o = 0;
end

CPtranslate(angle, C(1), C(2), C(3));
rotate(angle, [0 0 1], O, C);
rotate(angle, N, i, C);
rotate(angle, p, o, C);

loc = C+(r1 + r2)/norm(r1+r2)*l*1.07*l_u;
t = text(loc(1), loc(2), loc(3), label);

h.angle = angle;
h.text = t;