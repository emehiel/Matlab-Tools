function q_conj = quatConjugate(q)
%
% Returns the conjugate of q, q* = [-eps; eta]

q_conj = [-q(1:3,1); q(4,1)];