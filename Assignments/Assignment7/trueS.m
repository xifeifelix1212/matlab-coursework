function S = trueS(t)
%TRUES true solution for pjectile motion
% t will be the time at which you wish 
% to evaluate the projectiles position.
% The output is an array with x and y 
% positions at time t.
    x0 = 0;
    y0 = 0;
    v0 = 20;
    theta = pi/4;
    g = -9.81;

    v0x = v0*cos(theta);
    v0y = v0*sin(theta);

    x = x0 + v0x*t;
    y = y0 + v0y*t + 0.5 * g *t.^2;

    S = [x, y];

end

