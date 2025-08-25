function [x, d] = sphere_line_intersect(center, radius, line_dir, line_orig)

if (size(center,1) == 1)
    center = center';
end

if (size(line_dir,1) == 1)
    line_dir = line_dir';
end

if (size(line_orig,1) == 1)
    line_orig = line_orig';
end

a = norm(line_dir);
b = 2*dot(line_dir, (line_orig - center));
c = norm(line_orig - center)^2 - radius^2;

d = min(roots([a b c]));

x = line_orig + d*line_dir;