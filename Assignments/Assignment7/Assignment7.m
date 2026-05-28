%Assignment 7
%Felix Xi 
%Plottings refer to W10 part 1
%quiver function for #2
%Reed model: 50min part 1 of W10

%%
%Question one(Shark Tuna in W9 2dimention 30min)
%true solution
ind = 0;
S0 = [0,0];
x = 0;
y=0;
V0 = 20;%initial speed
g = -9.81;
theta = 45;
tf = 2.8;
h = 0.1;
for t = 0:h:tf
    ind = ind+1;
    S0(ind,:) = trueS(t);
end
hold on
plot(S0(:,1),S0(:,2),'g-','DisplayName',sprintf('Approx h=%.2f', h))
x = 0;
y=0;
V0 = 20;%initial speed
g = -9.81;
theta = 45;
tf = 2.8;
h = 0.1;
Vx = V0*cosd(theta);
Vy = V0*sind(theta);
S = [x,Vx,y,Vy];
%S = ode45(@changeInS,[0,tf],[x;Vx;y;Vy])

ind = 0;%index 
%Euler loop
for t = 0:h:tf
    ind = ind+1;
    S(ind+1,:) = S(ind,:)+h*(changeInS(ind,S(ind,:)))';
end

Error = sqrt((S(end,1)-S0(end,1))^2+(S(end,3)-S0(end,2))^2);
disp('Error = 1.4148 for h=0.1')
plot(S(:,1),S(:,3),'b-','DisplayName',sprintf('Approx h=%.2f', h))%h = 0.1 Blue
x = 0;
y=0;
V0 = 20;%initial speed
g = -9.81;
theta = 45;
tf = 2.8;
h = 0.05;
Vx = V0*cosd(theta);
Vy = V0*sind(theta);
S = [x,Vx,y,Vy];
ind = 0;%index 
%Euler loop
for t = 0:h:tf
    ind = ind+1;
    S(ind+1,:) = S(ind,:)+h*(changeInS(ind,S(ind,:)))';
end
Error = sqrt((S(end,1)-S0(end,1))^2+(S(end,3)-S0(end,2))^2);
disp('Error = 0.7074 for h=0.05')
plot(S(:,1),S(:,3),'k-','DisplayName',sprintf('Approx h=%.2f', h))%h=0.05 Black
x = 0;
y=0;
V0 = 20;%initial speed
g = -9.81;
theta = 45;
tf = 2.8;
h = 0.01;
Vx = V0*cosd(theta);
Vy = V0*sind(theta);
S = [x,Vx,y,Vy];
ind = 0;%index 
%Euler loop
for t = 0:h:tf
    ind = ind+1;
    S(ind+1,:) = S(ind,:)+h*(changeInS(ind,S(ind,:)))';
end
Error = sqrt((S(end,1)-S0(end,1))^2+(S(end,3)-S0(end,2))^2);
disp('Error = 0.1415 for h=0.01')
plot(S(:,1),S(:,3),'r-','DisplayName',sprintf('Approx h=%.2f', h))%h=0.01 red
hold off
%%
%Exercise 2 
%Equilibrium points are 0, 25 and 75
y = -5:100;
change = y.*(1-y/75).*(y/25-1);
figure(1)
plot(y,change)
hold on
plot([-5,100],[0,0],'k')
plot(0,0,'ok','LineWidth',3)
plot(25,0,'ok','LineWidth',3)
plot(75,0,'ok','LineWidth',3)
y = -5;
plot(-5,0,'or','LineWidth',1)
quiver(-5,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
y = 5;
plot(5,0,'or','LineWidth',1)
quiver(5,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
%Because the vectors near (0,0) all points towards (0,0), it is a stable
%equilibuium point
y = 15;
plot(15,0,'or','LineWidth',1)
quiver(15,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
y = 35;
plot(35,0,'or','LineWidth',1)
quiver(35,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
%Because the vectors near (25,0) all points away from (25,0), it is an unstable
%equilibuium point
y = 70;
plot(70,0,'or','LineWidth',1)
quiver(70,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
y = 80;
plot(80,0,'or','LineWidth',1)
quiver(80,0,y.*(1-y/75).*(y/25-1),0,AutoScale="on",LineWidth=2,Color='green',ShowArrowHead="on")
%Because the vectors near (75,0) all points towards (75,0), it is a stable
%equilibuium point
hold off
%%
%Exercise 3 
%x = y(1), v = y(2)
reedv1 = @(t,y) [y(2);-1*y(1)];%dx = v;dv = -x
ti =0;
tf =100;
X0=5;
V0=0;
[t,sol] = ode45(reedv1,[ti,tf],[X0,V0]);
x1 = sol(:,1);
v1 = sol(:,2);
figure(1)
plot(x1,v1,'r')
hold on
vectorf2(reedv1,t,-10:2:10,-10:2:10)
plot(0,0,'ok','LineWidth',3);
axis([-10,10,-10,10])
title('Reed model 1: Simple Harmonic Motion')
%The equilibrium point is at (0,0)
%Analysis of the nature of equilibrium point:
%Jacobian = [d/dx(V), d/dv(V);
            %d/dx(-1*x), d/dv(-1*x)]
         %= [0,1
            %-1,0]
%At (0,0), Jacobian = [0,1;-1,0]
eigs([0,1;-1,0]);
%since both eigenvalues are non-real; the equilibrium point is neutral
%stable
hold off
%%
reedv2 = @(t,y) [y(2);-1*y(1)-0.2*y(2)];%dx = v;dv = -x-0.2v
ti =0;
tf =100;
X0=5;
V0=0;
[t,sol] = ode45(reedv2,[ti,tf],[X0,V0]);
x1 = sol(:,1);
v1 = sol(:,2);
figure(2)
plot(x1,v1,'r')
hold on
vectorf2(reedv2,t,-10:10,-10:10)
plot(0,0,'ok','LineWidth',3);
axis([-10,10,-10,10])
title('Reed model 2: Damped Simple Harmonic Motion')
%The equilibrium point is at (0,0)
%Analysis of the nature of equilibrium point:
%Jacobian = [d/dx(V), d/dv(V);
            %d/dx(-1*x-0.2*v), d/dv(-1*x-0.2*v)]
         %= [0,1
            %-1,-0.2]
%At (0,0), Jacobian = [0,1;-1,-0.2]
eigs([0,1;-1,-0.2]);
%since both eigenvalues have real components <0 and complex components ≠0;
%the equilibrium point is stable spiral
hold off
%%
%reedv3 = @(t,y) [y(2);-1*y(1)+0.2*y(2)];%dx = v;dv = -x+0.2v
ti =0;
tf =100;
X0=5;
V0=0;
S0 = [X0;V0];
[t,sol] = ode45(@reedv3,[ti,tf],S0);
x1 = sol(:,1);
v1 = sol(:,2);
figure(3)
plot(x1,v1,'r')
hold on
vectorf2(@reedv3,t,-10:10,-10:10)
plot(0,0,'ok','LineWidth',3);
axis([-10,10,-10,10])
title('Reed model 3: Driven Simple Harmonic Motion')
%The equilibrium point is at (0,0)
%Analysis of the nature of equilibrium point:
%Jacobian = [d/dx(V), d/dv(V);
            %d/dx(-1*x+0.2*v), d/dv(-1*x+0.2*v)]
         %= [0,1
            %-1,+0.2]
%At (0,0), Jacobian = [0,1;-1,+0.2]
eigs([0,1;-1,+0.2])
%since both eigenvalues have real components >0 and complex components ≠0;
%the equilibrium point is unstable spiral
