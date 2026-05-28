function dS = changeOfV(t,S)
%Change equation for the speed of the rocket.
%   The function takes values t for time, v for valocity downward, m_fuel
%   from the onboard measurements
v = S(1);
m_fuel=S(2);
Isp = 327;
m_structure = 275000;
g = -9.8;
thrust = 22273000;
%change of the mass of fuel:
dm_fuel = thrust/(Isp*g);
if m_fuel <=0
    dm_fuel = 0;%stop burning fuel
    thrust = 0;%No thrust produced
end
%change of rocket's velocity:
dv = (thrust+g*(m_structure+m_fuel+t*dm_fuel)-v*dm_fuel)/(m_fuel+m_structure+t*dm_fuel);
dS = [dv;dm_fuel];
%I am confused for these commands. I don't know why line 20 produces
%different result than the S(end,1) in the workspace after excecuting ode45
%on changeOfV. 
    % fprintf('t = %2d \n',t)
    % fprintf('v = %2d \n',S(end,1))
    % distance_traveled = trapz(t,abs(S(:,1)))
end