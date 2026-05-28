function dS = changeInS(t,S)
%CHANGEINS Change function for projectile motion
% t is not used here, but is present for situations
% where we want to use Matlab solvers.
% S is an array of State variables [x, Vx, y, Vy]
% dS will be the change values based on the provided
% state.

    dx = S(2);
    dvx = t;
    dy = S(4);
    dvy = -9.81;
   
    dS = [dx; dvx; dy; dvy];

end
