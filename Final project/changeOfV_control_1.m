function dS = changeOfV_control_1(t,S)
%Modified velocity equation with proportional adjustment of thrust
%Modified from changeOfV_control(t,s) to prevent unnecessary computation
%  Use of if construct
    %State variables
v = S(1);%initial velocity
m_fuel = S(2);%initial fuel mass
%constants
Isp = 327;%Specific impulse in seconds
g = -9.8;%Gravitational accelaration
m_structure = 275000;%Rocket Structual mass
max_thrust = 73500000;%Maximum thrust(N)
%Dynamic thrust control
target_velocity = 0;% Target is to have zero final velocity
Kp = 0.075;%proportional gain(to be adjusted)
%Dynamic thrust control
thrust = floor(max(1,min(Kp*(target_velocity-v),33)))/33*max_thrust;%max thrust times the proportion of engines turned on
%the number of engines on is between 0 and 33
%fuel burn rate
%Stop thrust and fuel burn if fuel is exhausted
    if m_fuel <= 1&&v>10
        thrust = 0;
        dm_fuel = 0;
    else
        %fuel burn rate
        dm_fuel = thrust/(Isp*g);
    end
dv = (thrust+g*(m_structure+m_fuel+t*dm_fuel)-v*dm_fuel) / (m_fuel+m_structure+t*dm_fuel);
dS = [dv;dm_fuel];
end