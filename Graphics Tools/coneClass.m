classdef coneClass < hgsetget
    properties
        gHandle
        radiusX
        radiusY
        height
        direction
        origin
        nSides
    end
    methods
        function obj = coneClass(rx, ry, h, d, o, n)
            obj.radiusX = rx;
            obj.radiusY = ry;
            obj.height = h;
            obj.direction = d;
            obj.origin = o;
            obj.nSides = n;
        end

        function Draw(obj)
            r = (0:.1:1);

            [x, y, z] = cylinder(r, 40);

            x = obj.radiusX*x;
            y = obj.radiusY*y;
            z = obj.height*z;

            obj.gHandle = patch(surf2patch(x,y,z), 'edgeColor','none', 'faceColor', [.5 .5 .5]);

            translate(obj.gHandle, obj.origin(1), obj.origin(2), obj.origin(3))

            angle = acosd(dot([0 0 1], obj.direction/norm(obj.direction)));

            if (angle == 180)
                axis = [1 0 0];
                rotate(obj.gHandle, axis, angle, obj.origin);
            elseif (angle ~= 0)
                axis = cross([0 0 1], obj.direction);
                rotate(obj.gHandle, axis, angle, obj.origin);
            end
        end

    end
end