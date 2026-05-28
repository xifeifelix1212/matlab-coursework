%this function makes ode45 stop intergrating after parameters height,
%velocity and fuel decreased to zero
function [value,isterminal,direction] = engine_cutoff(t,S)
        h = S(3); %Height
        fuel = S(2);%mass of fuel
        %v = S(1)%velocity
        %time_elapsed = t(end)
        %Event triggers
        value = [h+10;fuel];%;12-time_elapsed];
        %check height and velocity to be within tolerance
        isterminal = [1;1];%Stop ode45 when event occurs
        direction = [-1;-1];%Detect when fuel and height decreased to zero
end


