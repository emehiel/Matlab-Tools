function h = basis(length, refFrame, varargin)

if isempty(length)
    length = 1;
end
l105 = length*1.05;
l05 = length*.05;

if isempty(varargin)
    x_h = arrow([0 length],[0 0], [0 0], 'facecolor', [.8 .8 0]);
    y_h = arrow([0 0],[0 length], [0 0], 'facecolor', [0 .8 0]);
    z_h = arrow([0 0],[0 0], [0 length], 'facecolor', [.8 0 0]);
else
    x_h = arrow([0 length],[0 0], [0 0], varargin{:});
    y_h = arrow([0 0],[0 length], [0 0], varargin{:});
    z_h = arrow([0 0],[0 0], [0 length], varargin{:});
end

[px, py, pz] = sphere(32);
cbf = length/30;
b = surface(px*cbf, py*cbf, flip(pz*cbf));
b.FaceColor = "b";
b.EdgeColor = "none";

xs = [l105, l05, 0];
ys = [l05, l105, 0];
zs = [0, 0, l105];

if (isempty(refFrame) || strcmp(refFrame, 'xyz'))
    t = {'$\vec{x}$', '$\vec{y}$', '$\vec{z}$'};
elseif strcmp(refFrame,'inertial')
    t = {'$\vec{x}_N$', '$\vec{y}_N$', '$\vec{z}_N$'};
elseif strcmp(refFrame, 'ECI')
    t = {'$\vec{x}_{ECI}$', '$\vec{y}_{ECI}$', '$\vec{z}_{ECI}$'};
elseif strcmp(refFrame,'body')
    t = {'$\vec{x}_b$', '$\vec{y}_b$', '$\vec{z}_b$'};
elseif strcmp(refFrame, 'LVLH')
    t = {'$\vec{x}_{LVLH}$', '$\vec{y}_{LVLH}$', '$\vec{z}_{LVLH}$'};
elseif strcmp(refFrame, 'ENU')
    t = {'$\vec{E}$', '$\vec{N}$', '$\vec{U}$'};
elseif iscell(refFrame)
    t = refFrame;
end

labels = text(xs, ys, zs, t, 'Interpreter', 'latex', 'Color', 'black');

%h = CPGmerge(x_h, y_h, z_h);

%h = [h, labels'];
% Make this an hgTransforGroup for speed!
h = [x_h, y_h, z_h, labels'];

% if length(varargin) > 1
%     set(h, varargin{2:end});
% end