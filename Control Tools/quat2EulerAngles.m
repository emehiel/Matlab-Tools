function E = quat2EulerAngles(q)

C = quat2C(q);

E = C2EulerAngles(C);