function v = calculate_orbital_velocity(altitude_km)
    % Calculate_orbital_velocity Calculates the orbital velocity of a satellite.
    % Inputs:
    %   altitude_km - The altitude of the satellite above Earth's surface in kilometers.
    % Outputs:
    %   v - The orbital velocity in kilometers per second (km/s).

    % 1. Constants definition
    MU_EARTH = 398600.4418; % Earth's standard gravitational parameter (km^3/s^2)
    R_EARTH = 6371.0;       % Earth's mean radius (km)

    % 2. Input validation
    if altitude_km < 0
        error('Altitude cannot be negative. The satellite must be above the surface.');
    end

    % 3. Calculate total orbital radius (distance from the center of the Earth)
    orbital_radius = R_EARTH + altitude_km;

    % 4. Calculate orbital velocity
    v = sqrt(MU_EARTH / orbital_radius);
end
