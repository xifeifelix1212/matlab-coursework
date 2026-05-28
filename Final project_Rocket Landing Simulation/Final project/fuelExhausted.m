function [value,isterminal,direction] = fuelExhausted(t,S)
        m_fuel = S(2);
        value = [m_fuel;10-t(end)];%Check for fuel
        isterminal = [1;1];%Stop ode45 when event occurs
        direction = [-1;-1];%Detect when fuel decreased to zero
end
%For whatever reason, this seems to make the program run forever. Must use
%a different method.