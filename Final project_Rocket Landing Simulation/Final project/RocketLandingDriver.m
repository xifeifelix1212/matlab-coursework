%This program simulates the propulsive landing of a rocket.
%Reference frame: earth. positive displacement as going away from earth
%Define constants 
v_initial = -343;
h_initial = 1865;
%h = -10%freefall distance 
g = -9.8;
Isp = 327;%defined as v_exhaust/g
v_exhaust=Isp*g;
h=0;
delta_v_target = -sqrt(2*g*h+v_initial^2);
delta_h_target = h_initial+h;%should also equal to ignition height
thrust = 22273000;%10/33 of max thrust of spacex superheavy booster, equal to -V_exhaust*dm_fuel,positive and points upward
m_structure = 275000;
%M_fuelmax = 3400000;
dm_fuel = thrust/(Isp*g);%change of mass of fuel per second (<0)
%% part 1:examine the behavior of the rocket without freefall. The rocket initially have m_fueltest = 70085kg fuel
m_fueltest = 70085;%mass of propellants used for the real landing burn
burn_time = -m_fueltest/dm_fuel;
V0 = [-343;m_fueltest];%initial states of the rocket. 
[t,S]=ode45(@changeOfV,[0 burn_time],V0);
figure(1)
plot(t,S(:,2),'-g')
title('fuel mass of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('fuel remaining of the rocket in kg','FontSize',12)
grid on 
    %figure 2 shows that the rocket consumes its fuel linearly from mass
%m_fueltest to 0kg.
figure(2)
plot(t,S(:,1),'-b')
title('velocity of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('speed of the rocket in m/s','FontSize',12)
grid on 

    %figure 1 shows that the rocket changes speed from negative to positive
%relative to ground during the burn time. Additionally, the rate of change
%of velocity increases with time. These all agrees with the induition.

    %However, it appears to be that the velocity grows too fast if fuel is
%exceeding 200000kg. So there is no need to go to the full fuel capacity.
%% Part 2: Checking if the rocket hit the ground too hard
%In this case, the rocket falls 0m down. 
v_final = S(end,1);
h = 0;
distance_traveled = trapz(t,abs(S(:,1)));
v_difference = (v_final);
distance_difference = (distance_traveled-h_initial);
if abs(distance_difference)<=1&&abs(v_difference)<=1
    disp('The rocket landed safely')
    safety = true;
    fprintf('\nThe velocity difference of the rocket is:\n')
    fprintf('v_difference = %2d\n',v_difference)
    fprintf('\nThe distance_difference of the rocket is:\n')
    fprintf('distance_difference = %2d\n',distance_difference)
else
    disp('Rocket hits the ground too hard. Flight termination sequence initiated')
    safety = false;
end
if distance_difference>1
    disp('The rocket is still in the air when it ran out of fuel.')
elseif distance_difference<-1
    disp('The rocket lands in its own explosion crater.')
else
    disp('The rocket lands back to the launch pad.')
end
if v_difference>1
    disp('The rocket is going up when it ran out of fuel.')
elseif v_difference<-1
    disp('The rocket is going down when it ran out of fuel.')
else
    disp('The rocket lands back to the launch pad.')
end
%% Part 3: Changing the amount of fuel at the start of the landing burn?
%Instead of fixing the mass of fuel for the initial condition, we can
%generate an array of fuel masses, implying the need of an adaptive
%function that modifies v(t) for each specific mass of fuel
%We do need to fix h and v_initial for now. 

for ii = [1:223573]%incrementing the amount of fuel by 1kg
    V0=[v_initial;ii];
    burn_time = -ii/dm_fuel;
    options = odeset('RelTol',1e-10,'AbsTol',1e-10);
    [t,S]=ode45(@changeOfV,[0 burn_time],V0,options);
    v_final = S(end,1);
    distance_traveled = trapz(t,abs(S(:,1)));
    v_difference = (v_final);
    distance_difference = (distance_traveled-h_initial);
    if abs(distance_difference)<10
        break
    end
    if abs(distance_difference)<=10&&abs(v_difference)<=10
        safety = true
        fuel_possible(ii)=safety
    else
        safety = false;
        fuel_possible(ii)=safety;
    end
   
end
[max_val,max_loc] = max(fuel_possible);
% Well... this is embarassing. According to my algorithm, all of the points
% of fuel masses could not produce velocity and distance within the
% tolerance.
%For example, for landing within the distance of tolerance,
%ii = 70085=mass of fuel
% v_final = 394.7489, which is out of tolerance for velocity
%% Part 4: Seems like we need to adjust thrust
%Throttleing the rocket can have complicated changes of v_exhaust, thrust,
%and dm_fuel. For simplicity, assume that the rocket achieves this simply
%by turning on/off engines as needed.
S(2) = 0;
%Try part 3 again with the new function
for ii = [224300];%incrementing the amount of fuel by 1kg
    V0=[v_initial;ii];
    %burn_time = -ii/dm_fuel;
    %↑This is not good...rate of fuel consumption is changing.
    %Try setting an arbitrarily large time span
    burn_time = 20;
    options = odeset('RelTol',1e-10,'AbsTol',1e-10);%'Events',@fuelExhausted);%Attempt to lower errors and also stop program when fuel = 0
    %output results
        % [t,S,te,Se,ie]=ode45(@changeOfV,[0 burn_time],V0,options);
        % burn_time = te;
    %Using event function did not work. Try manual detection
    [t,S] = ode45(@changeOfV_control,[0 burn_time],V0,options);
%Find the time when m_fuel <= 0 
    index = find(S(:,2) <= 0, 1,"first");
    burn_time = t(index);
    v_final = S(index,1);
    distance_traveled = trapz(t(1:index,1),abs(S(1:index,1)));
    v_difference = (v_final);
    distance_difference = (distance_traveled-h_initial);
    if abs(distance_difference)<10
        break
    end
    if abs(distance_difference)<=10&&abs(v_difference)<=10
        safety = true;
        fuel_possible(ii)=safety
    else
        safety = false;
        fuel_possible(ii)=safety;
    end
   
end
[max_val,max_loc] = max(fuel_possible);
display([max_val,max_loc])
%OK, the run time is definitely more than the time it takes to consume all
%the fuel... 

%% going back to part 1 and try the new function to examine its behavior
burn_time = 100;
V0 = [-343;22345];%initial states of the rocket. 
[t,S]=ode45(@changeOfV_control,[0 burn_time],V0);
figure(1)
plot(t,S(:,2),'-g')
title('fuel mass of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('fuel remaining of the rocket in kg','FontSize',12)
grid on 
%figure 2 shows that the rocket consumes its fuel linearly from mass
%m_fueltest to 0kg.
figure(2)
plot(t,S(:,1),'-b')
title('velocity of the rocket with respect to time','FontSize',12)
xlabel('time elapsed in seconds','FontSize',12)
ylabel('speed of the rocket in m/s','FontSize',12)
grid on 
%looks like the rocket never decelarates to 0m/s...
%change Kp from 0.08 to 0.1
%Try event detection manually
index = find(S(:,2) <= 0, 1,"first");
    burn_time = t(index)
    v_final = S(index,1)
    distance_traveled = trapz(t(1:index,1),abs(S(1:index,1)))
    v_difference = (v_final);
    distance_difference = (distance_traveled-h_initial);
%Results seemed promising.However, there does not seem to have a perfect Kp
%to minimize both v_difference and distance_difference
%% Part 5: Redo part 3 with the updated changeOfV_control_1 and the event function
clear
%Initial conditions 
v_initial = -343;%initial velocity
h_initial = 1865;%initial altitude
fuel_mass_range = [223570:223573];%fuel masses to test
%Loop over initial fuel mass
for ii = fuel_mass_range
    V0 = [v_initial;ii];%Initial velocity and fuel mass
    tspan = [0,1000];%Large upper bound for now
    %Set options with event function for fuel exhaustion 
    options = odeset('RelTol',1e-10,'AbsTol',1e-10,'Events',@fuelExhausted);
    %Run ode solver, dS = changeOfV_control_1
    [t,S,te,Se,ie] = ode45(@changeOfV_control_1,tspan,V0,options);
    %Extract results 
    burn_time = te;%Time when fuel runs out
    v_final = Se(1);%Final velocity
    m_fuel_final = Se(2);%Final fuel mass(Should be zero)
    %calculate distance traveled
    distance_traveled = trapz(t,S(:,1));%Integrate velocity over time
    distance_to_ground = h_initial+distance_traveled;
    %Check if landing conditions are satisfied
    index = 0;%location of the m_fuel for successful landings
    if abs(distance_to_ground)<10&&abs(v_final)<10
        disp('Rocket landed safely')
        fprintf('Burn time: %.2f s\n',burn_time)
        fprintf('Final velocity: %.2f m/s\n', v_final)
        fprintf('Distance to groud at MECO: %.2f m\n', distance_to_ground)
        break;%this stops the loop for the smallest fuel mass
    else
        disp('Rocket did not land safely. Try a different fuel mass range...')
    end
end
figure(1)
plot(t,S(:,1))%speed of the rocket 
grid on