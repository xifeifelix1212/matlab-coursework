function dS = changeOfV_control(t,S)
%Modified velocity equation with proportional adjustment of thrust
%   Detailed explanation goes here
v = S(1);
m_fuel = S(2)
Isp = 327;
g = -9.8;
m_structure = 275000;
%Dynamic thrust control
target_velocity = 0;% Target is to have zero final velocity
Kp = 0.75;%proportional gain(to be adjusted)
thrust = floor(max(0,min(Kp*(target_velocity-v),33)))/33*73500000;%max thrust times the proportion of engines turned on
%the number of engines on is between 0 and 33
%fuel burn rate
dm_fuel = thrust/(Isp*g)+0.01;
dv = (thrust+g*(m_structure+m_fuel+t*dm_fuel)-v*dm_fuel) / (m_fuel+m_structure+t*dm_fuel);
dS = [dv;dm_fuel];
end