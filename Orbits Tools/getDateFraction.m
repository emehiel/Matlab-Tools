function df = getDateFraction(HMS)

df = HMS(1)*60*60 + HMS(2)*60 + HMS(3);

df = df/(23*60*60 + 56*60 + 4.0905);