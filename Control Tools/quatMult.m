function r = quatMult(p, q)
% multiplies two quaternions assuming column vector format
%
% q = [eps_q; eta_q]
% p = [eps_p; eta_p]
%
% r = [eps_r; eta_r]

% get the parts of q
eps_q = q(1:3,1);
eta_q = q(4,1);

% get the parts of p
eps_p = p(1:3,1);
eta_p = p(4,1);

r = [eta_p*eps_q + eta_q*eps_p + cross(eps_p,eps_q);
    (eta_p*eta_q - eps_p'*eps_q)];