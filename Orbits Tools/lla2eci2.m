function pos = lla2eci2(lat, lon, alt, JD)
%% Returns the ECI position given latitue, longitude, altitude, and Julian Date
% The ECI component vectors returned is in units of km
Re = 6378.137; %km
gst = ct2lst(lon, JD); %deg
theta = (gst) * pi/180.0; %rad

r = (Re + alt)*cos(lat*pi/180.0); % km

pos(1, 1) = r*cos(theta);% km
pos(2, 1) = r*sin(theta);% km
pos(3, 1) = (alt+Re)*sin(lat*pi/180.0);% km