function q = DCMtoQuat(DCM)

eta = sqrt(trace(DCM)+1)/2;

eps(1) = (DCM(2,3)-DCM(3,2))/4/eta;
eps(2) = (DCM(3,1)-DCM(1,3))/4/eta;
eps(3) = (DCM(1,2)-DCM(2,1))/4/eta;

q = [eps'; eta];