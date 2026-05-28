%Assignment 3 Iterations and loops
%%
% iteration worksheet problem 1
size = 5;
grd = zeros(size);
for ii = 1:size
    for jj =1:size
        grd(ii,jj)=jj-1;
    end
end
disp(grd);
%%
% iteration worksheet problem 2
size = 5;
grd = zeros(size);
for ii = 1:size
    for jj =1:size
        grd(ii,jj)=ii-1;
    end
end
disp(grd);

%%
% iteration worksheet problem 3
size = 5;
grd = zeros(size);
for ii = 1:size
    for jj = 1:size
        grd(ii,jj) = ii*size-jj+1;
    end
end
disp(grd)
%%
% iteration worksheet problem 4
size = 5;
grd = zeros(size);
for ii = 1:size
    for jj = 1:size
        grd(ii,jj) = jj+(size-ii)*size;
    end
end
disp(grd)
%%
% Example 5.7 Projectile motion 
g = -9.81;
v0 = 20;
range = zeros(1,91);
%max range calc
for ii = 0:90
    theta = ii;
    vx0 = v0*cosd(theta);
    vy0 = v0*sind(theta);
    maxtime = -2*vy0/g;
    range(ii+1) = vx0*maxtime;
    %caution: index = ii+1
end
%Gen tbl ranges
fprintf('range versus angle theta:\n');
for ii = 0:90
    theta = ii;
    fprintf(' %2d    %8.4f\n',theta, range(ii+1));
end
%Calc maxrange and angle
[maxrange,index] = max(range);
maxangle = index - 1;
fprintf('\nMax range is %8.4f at %2d degrees.\n',...
  maxrange,maxangle);
%trajectory plot
for ii = 5:10:85
    theta = ii;
    vx0 = v0*cosd(theta);
    vy0 = v0*sind(theta);
    maxtime = -2*vy0/g;
    %(x,y)
    x = zeros(1,21);
    y = zeros(1,21);
    for jj = 0:20
        time = jj*maxtime/20;
        x(jj+1)= vx0 * time;
        y(jj+1)= vy0 * time + 0.5*g*time^2;
    end
    plot(x,y,'b');
    if ii == 5
        hold on;
    end
end
%Title and axis
title ('\bfTrajectory of Ball vs Initial Angle \theta');
xlabel('\bf\itx \rm\bf(meters)');
ylabel('\bf\ity \rm\bf(meters)');
axis ([0 45 0 25])
grid on;
%plt mxrange 
vx0 = v0 * cosd(maxangle);
vy0 = v0 * sind(maxangle);
maxtime = -2*vy0/g;
% (x,y)
x = zeros(1,21);
y = zeros(1,21);
for jj = 0:20
    time = jj*maxtime/20;
    x(jj+1) = vx0*time;
    y(jj+1) = vy0 * time + 0.5*g*time^2;
end
plot(x,y,'r','LineWidth',3);
hold off
%%
%5.6
jj = 0;
for ii = -32768:32767
    jj = jj+1;
end
disp(jj)
jj = 0;
for ii = 32768:32767
    jj = jj+1;
end
disp(jj)
jj = 0;
for ii = 2:4:3
    jj = jj+1;
end
disp(jj)
jj = 0;
for ii = ones(5,5)
    jj = jj+1;
end
disp(jj)
jj = 0;
%%
%5.7
ires = 0;
num = 0;
for index = -12:12
    ires = ires + 1;
    num = num + 1;   
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)

num = 0;
ires = 0;
for index = 10:-2:1
          
    if index == 6
             
        continue;

    end
          
    ires = ires + index;
    num = num + 1;   
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)
ires = 0;
num = 0;
for index = 10:-2:1
    if index == 6
        break;
    end
    ires = ires + index;
    num = num + 1;
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)
ires = 0;
num = 0;
for index1 = 10:-2:1
    for index2 = 2:2:index1
        if index2 == 6
            break
        end
        ires = ires + index2;
        num = num + 1;
    end
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)
%%
%5.8
ires = 1;
num = 0;
while mod(ires,16) ~= 0
    fprintf('ires is: %d\n',ires)
    ires = ires + 1;
    num = num+1;
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)

ires = 2;
num = 0;
while ires <= 100
    ires = ires^2;
    num = num + 1;
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)

ires = 2;
num = 0;
while ires > 100
    ires = ires^2
end
fprintf('ires = %d\n',ires)
fprintf('number of loop excecutions = %d\n',num)