function h = disk(a, b, varargin)
%
% h = disk(a, b) forms an ellipse with semi-major and minor axes a and b.
%
% h = cylin(a, b, 'PropertyName',PropertyValue,...) sets any patch
% properties.
%
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

th = linspace(0,2*pi, 64);

if (b < a)
    warning('b is less than a');
    temp = a;
    a = b;
    b = temp;
end
e = sqrt(1 - b^2/a^2);
r = a*(1-e^2)./(1+e.*cos(th));
x = r.*cos(th);
y = r.*sin(th);

h = patch(x,y, [.8 .8 .8], 'edgeColor','none', varargin{:});