function COEs = referenceMissionFactory( missionName )

switch missionName
    case 'geoSat'
        Spacecraft Orbit Properties
        h = 42164*3.075; % km^2/s
        e = 0.0; % none
        Omega = 0*pi/180; % radians
        inclination = 0*pi/180; % radians
        omega = 0*pi/180; % radians
        nu = 0*pi/180; % radians
    case 'cubeSat'
        % Spacecraft Orbit Properties for CubeSat Mission
        h = 55759; % km/s^2
        e = 0.001; % none
        Omega = 10*pi/180; % radians
        inclination = 42*pi/180; % radians
        omega = 22*pi/180; % radians
        nu = 0*pi/180; % radians
    case 'cuboidSat'
    otherwise
        fprintf('Error, no such mission is found! Try again!\n')
end

COEs = [h e Omega inclination omega nu];
