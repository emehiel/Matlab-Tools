function zeta = invMp(Mp)
% Returns the required damping ratio, zeta, for a given absolute Max
% Overshoot in absolute value (not percentage)

zeta = sqrt(log(Mp)^2/(pi^2 + log(Mp)^2));
