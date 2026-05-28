function dS = changeOfV_build_1(t,S)
%Change equation for the speed of the rocket.
%   The function takes values t for time, v for valocity downward, and m_fuel
%   from the onboard measurements to compute the change of fuel mass
%   dm_fuel and the change of velocity dv.
%Upon inspecting the graph generated, it appears to be that the velocity in
%figure 1 actually represents the velocity of the center of mass of the
%entire system, since only the velocity of rocket is the value of interest,
%a new model is needed. 
v = S(1);
m_fuel=S(2);
Isp = 327;
m_structure = 275000;
g = -9.8;
v_exhaust=Isp*g;
thrust = 22273000;
%change of the mass of fuel:
dm_fuel = thrust/(Isp*g);
%change of rocket's velocity:
dv = (g*(m_structure+m_fuel)-2*v*dm_fuel-v_exhaust*dm_fuel)/(-(m_fuel+m_structure));
dS = [dv;dm_fuel];
end