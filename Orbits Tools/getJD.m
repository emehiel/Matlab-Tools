function JD = getJD(UT, year, month, day)

j0 = J0(year, month, day);

JD = UT/24 + j0;

%fprintf('JD  = %10.3f', JD);