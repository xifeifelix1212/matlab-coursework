%This function tracks changes to the state variables velocity, mass of
%fuel and height from ground
%The function is called by the ode45 solver to determine the final state
%variables when the event was triggered
function dS = changeOfV_control_2(t,S)
v = S(1);%initial velocity
m_fuel = S(2);%initial fuel mass
h = S(3); %initial height from ground
%constants
Isp = 327;%Specific impulse in seconds
g = -9.8;%Gravitational accelaration
m_structure = 275000;%Rocket Structual mass
structual_weight = m_structure*9.8;%minimum thrust
max_thrust = 73500000;%Maximum thrust(N)
minimum_number_engines = ceil(structual_weight/max_thrust*33);
%Dynamic thrust control
target_velocity = 5;% Target is to have minimal final velocity
Kp = 0.1;%proportional gain(to be adjusted)
%Dynamic thrust control
dynamic_number_engines = floor(Kp*(target_velocity-v));%number of engines fired depending on thrust
if m_fuel > 100 && h > 300 && v<-50 %If the rocket is still in the air and going down
    thrust = max(minimum_number_engines,min(dynamic_number_engines,33))/33*max_thrust;
    %max thrust times the proportion of engines turned on
    %the number of engines on is between 0 and 33
    %specific impulse is constant.
elseif h>30&&v<=0
    %pulsed thrust at low altitudes to get the rocket down
    if v<=0.01
        %make engine to scrub off only excessive speed 
        thrust = max(minimum_number_engines,min(dynamic_number_engines,33))/33*max_thrust
        
    else
        thrust = 0;%Allow rocket to freefall
    end
else
    thrust = 0; %Engine cut off when either having 0kg fuel or 3m from ground
end 
%fuel burn rate
%Stop thrust and fuel burn if fuel is exhausted
    if thrust > 0 
        dm_fuel = thrust/(Isp*g);
    else
        dm_fuel = 0;
    end

%Velocity derivative(accelaration)
dv = (thrust+g*(m_structure+m_fuel)-v*dm_fuel) / (m_fuel+m_structure+t*dm_fuel);
%Change of the height of the rocket
dh = v 
%return all the changes as a column vector
dS = [dv;dm_fuel;dh];
end

%Revision log:

    %Modified velocity equation with proportional adjustment of thrust
    %Modified from changeOfV_control(t,s) to prevent unnecessary computation by
%using if statements 
    %Modified from changeOfV_control_1(t,S) to track distance traveled and to
%eliminate time dependancies 

