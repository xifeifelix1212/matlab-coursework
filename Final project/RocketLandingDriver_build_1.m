%This program simulates the propulsive landing of a rocket.
%Define constants 
v_initial = 343;
h_initial = 1865;
h = 10%freefall distance 
g = 9.8;
Isp = 327;
delta_v_target = sqrt(2*g*h+v_initial^2);
delta_h_target = h_initial-h;%should also equal to ignition height
thrust = 22273000;
m_structure = 275000;
M_fuelmax = 3400000;
%increments_number = length(m_fueltest);
dm_fuel = thrust/(Isp*g);
m_fueltest = 3400000;%mass of propellants used for the real landing burn
burn_time = m_fueltest/dm_fuel;
Isp = 327;
V0 = [-343;m_fueltest];%initial states of the rocket. 
[t,S]=ode45(@changeOfV_build_1,[0 burn_time],V0);
figure(1)
plot(t,S(:,1),'-b')
title('velocity of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('speed of the rocket in m/s','FontSize',12)
grid on 
figure(2)
plot(t,S(:,2),'-g')
title('fuel mass of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('fuel remaining of the rocket in kg','FontSize',12)
grid on 