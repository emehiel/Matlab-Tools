function h = plate(xlim, ylim, zlim, varargin)
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

vertices = [xlim(1) ylim(1) zlim(1);
            xlim(2) ylim(2) zlim(2);
            xlim(3) ylim(3) zlim(3);
            xlim(4) ylim(4) zlim(4)];

faces = [1 2 3 4];

if isempty(varargin)
    h = patch('vertices', vertices, 'faces', faces, 'edgeColor','none', 'faceColor', [.5 .5 .5]);
else
    h = patch('vertices', vertices, 'faces', faces, 'edgeColor','none', varargin{:});
end

reducepatch(h, 2);