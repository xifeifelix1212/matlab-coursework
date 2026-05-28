%this function makes ode45 stop intergrating after parameters height and
%m_fuel decreased to zero
function [value,isterminal,direction] = engine_cutoff(t,S)
        
        m_fuel = S(2)%Fuel mass
        %Event triggers
        value = [m_fuel;10-t(end)];%Check height and fuel mass; stop if both <= 0; Stop also at t = 10 
        isterminal = [1;1];%Stop ode45 when event occurs
        direction = [-1;-1];%Detect when fuel and height decreased to zero
end


