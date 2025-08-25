function h = dish(rx, ry, l, varargin)
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

r = (0:.1:1).^(1/2);

[x, y, z] = cylinder(r);

x = rx*x;
y = ry*y;
z = l*z;

if isempty(varargin)
    h = patch(surf2patch(x,y,z), 'edgeColor','none', 'faceColor', [.5 .5 .5]);
else
    h = patch(surf2patch(x,y,z), 'edgeColor','none', varargin{:});
end