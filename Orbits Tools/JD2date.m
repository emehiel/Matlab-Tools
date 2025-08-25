function [fod, day, month, year] = JD2date(JD)

    IJD = floor(JD + 0.5);
    L = floor(IJD + 68569);
    N = floor(4 * L / 146097);
    L = L - floor((146097*N + 3)/4);
    I = floor(4000*(L + 1)/1461001);
    L = L - floor(1461 * I / 4) + 31;
    J = floor(80 * L / 2447);
    K = L - floor(2447 * J / 80);
    L = floor(J/11);
    J = J + 2 - 12*L;
    I = 100*(N - 49) + I + L;
    
    day = K;
    month = J;
    year = I;
    monthString = monthOfYear(J);
    dayString = dayOfWeek(JD);
    fod = JD - (floor(JD - 0.5) + 0.5);
% 	
%     MONTH(J,M)
% 	DAYWEEK (JD,DW)
% 
% 
function M = monthOfYear(J)

if (J == 1)
   M='Jan';
elseif (J == 2) 
   M='Feb';
elseif (J == 3) 
   M='Mar';
elseif (J == 4) 
   M='Apr';
elseif (J == 5) 
   M='May';
elseif (J == 6) 
   M='Jun';
elseif (J == 7) 
   M='Jul';
elseif (J == 8) 
   M='Aug';
elseif (J == 9) 
   M='Sep';
elseif (J == 10) 
   M='Oct';
elseif (J == 11) 
   M='Nov';
else
   M='Dec';
end


function DW = dayOfWeek(JD)

D=(JD+1.)/7.;
NDW=floor((D-floor(D))*7+0.5);
if (NDW == 0)
    DW='Sun';
elseif (NDW == 1)
    DW='Mon';
elseif (NDW == 2)
    DW='Tue';
elseif (NDW == 3)
    DW='Wed';
elseif (NDW == 4)
    DW='Thu';
elseif (NDW == 5)
    DW='Fri';
else
    DW='Sat';
end