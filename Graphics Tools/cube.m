function h = cube(xlim, ylim, zlim, varargin)
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

vertices = [xlim(1) ylim(1) zlim(1);
            xlim(2) ylim(1) zlim(1);
            xlim(2) ylim(2) zlim(1);
            xlim(1) ylim(2) zlim(1);
            xlim(1) ylim(1) zlim(2);
            xlim(2) ylim(1) zlim(2);
            xlim(2) ylim(2) zlim(2);
            xlim(1) ylim(2) zlim(2)];

faces = [1 2 6 5;
         2 3 7 6;
         3 4 8 7;
         4 1 5 8;
         1 2 3 4;
         5 6 7 8];

if isempty(varargin)
    h = patch('vertices', vertices, 'faces', faces, 'edgeColor','none', 'faceColor', [.5 .5 .5]);
else
    h = patch('vertices', vertices, 'faces', faces, varargin{:});
end

%reducepatch(h, 12);