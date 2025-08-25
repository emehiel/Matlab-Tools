function MJD = date2MJD(date)

month = date(1);
day = date(2);
year = date(3);

day_fraction = getDateFraction(date(4:6));

if (day_fraction < 0.5)
    day_fraction = day_fraction + 0.5;
    day = day - 1;
else
    day_fraction = day_fraction - 0.5;  
end

day = day + day_fraction;

a = floor((14 - month)/12);

y = year + 4800 - a;
m = month + 12*a - 3;

JD = day + floor((153*m+2)/5) + 365*y +floor(y/4) - floor(y/100) + floor(y/400) -32045;

MJD = JD - 2400000.5;