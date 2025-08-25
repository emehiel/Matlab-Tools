function [rotor, varargout] = gimbal(rotor_size, varargin)
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

rotor_axel = cylin(1,1,rotor_size/2, 40);
spin_axis = arrow([0 0],[0 0], [0 rotor_size*1.2],'facecolor','red');
st = text(0,0,rotor_size*1.3, '$\hat{\mathrm{s_1}}$','Interpreter','latex','fontsize',14);
gimbal_axis = arrow([0 0], [0 rotor_size*1.2], [0 0], 'facecolor','red');
gt = text(0,rotor_size*1.3, 0, '$\hat{\mathrm{g}}$','Interpreter','latex','fontsize',14);
trans_axis = arrow([0 rotor_size*1.2], [0 0], [0 0], 'facecolor','red');
tt = text(rotor_size*1.3, 0, 0, '$\hat{\mathrm{t}}$','Interpreter','latex','fontsize',14);

% Gimbal Frame
c1 = cylin(1,1,rotor_size/2, 40);
c2 = cylin(1,1,rotor_size, 40);
rotate(c2, [1 0 0], 90, [0 0 0]);
c3 = cylin(1,1,rotor_size, 40);
rotate(c3, [1 0 0], 90, [0 0 0]);
c4 = cylin(1,1,rotor_size/2, 40);

% Gimbal Axels
gimbal_axel_1 = cylin(1,1,rotor_size/5, 40);
rotate(gimbal_axel_1, [1 0 0], 90, [0 0 0]);
translate(gimbal_axel_1,0,rotor_size - rotor_size/5 - 2,0);
gimbal_axel_2 = cylin(1,1,rotor_size/5, 40);
rotate(gimbal_axel_2, [1 0 0], 90, [0 0 0]);
translate(gimbal_axel_2,0,-rotor_size/2,0);

translate(rotor_axel, 0,0,-rotor_size/4);
translate(c1, 0,-rotor_size/2,-rotor_size/4);
translate(c2, 0,rotor_size/2, -rotor_size/4);
translate(c3, 0,rotor_size/2,rotor_size/4);
translate(c4, 0,rotor_size/2,-rotor_size/4);

% Rotor
rotor = cylin(8,8,4, 40,'top','facecolor',[.4 .4 1]);
translate(rotor, 0,0,-2);
rotor = CPGmerge(rotor, spin_axis,gimbal_axis,trans_axis);
rotor = [rotor st gt tt];

% Merged Gimbal Frame
inner_gimbal_frame = CPGmerge(c1,c2,c3,c4,rotor_axel,gimbal_axel_1,gimbal_axel_2);

varargout(1) = {inner_gimbal_frame};
if nargin > 1
    c1 = cylin(1,1,rotor_size, 40);
    c2 = cylin(1,1,rotor_size*1.4, 40);
    rotate(c2, [1 0 0], 90, [0 0 0]);
    c3 = cylin(1,1,rotor_size*1.4, 40);
    rotate(c3, [1 0 0], 90, [0 0 0]);
    c4 = cylin(1,1,rotor_size, 40);
    
    translate(c1, 0,-rotor_size/1.4,-rotor_size/2);
    translate(c2, 0,rotor_size/1.4, -rotor_size/2);
    translate(c3, 0,rotor_size/1.4,rotor_size/2);
    translate(c4, 0,rotor_size/1.4,-rotor_size/2);
    
    gimbal_axel_1 = cylin(1,1,rotor_size/5, 40);
%    rotate(gimbal_axel_1, [1 0 0], 90, [0 0 0]);
    translate(gimbal_axel_1,0,0, rotor_size/2);
    gimbal_axel_2 = cylin(1,1,rotor_size/5, 40);
%    rotate(gimbal_axel_2, [1 0 0], 90, [0 0 0]);
    translate(gimbal_axel_2,0,0, -rotor_size/2 - rotor_size/5);

    outer_gimbal_frame = CPGmerge(c1,c2,c3,c4,gimbal_axel_1,gimbal_axel_2);

    varargout(2) = {outer_gimbal_frame};
end