%%Assignment 4: iteration 2
%felix xi
%%
% Example 5.6: fitting line to noisy measurements
% i -- loop index
% n -- number in input [x y] points
% m -- slope of the line
% sumx -- sum of all x values
% sumy -- sum of all y values
% sumx2 -- sum of all x values sqared
% sumxy -- sum of all x*y values
% temp -- variable for reading user input
% x -- array of x 
% xbar -- average of x
% y -- array of y 
% ybar -- average of y
% b -- y intercept
disp('This program performs a least-sqares fit of an');
disp('input data set to a straght line');
n = input('Enter the number of input [x y] points: ');
%read input data
for i = 1:n
    temp = input('Enter [x y] pair: ');
    x(i) = temp(1);
    y(i) = temp(2);
end
%Accumulate stats
sumx = 0;
sumy = 0;
sumx2 = 0;
sumxy = 0;
for i = 1:n
    sumx = sumx + x(i);
    sumy = sumy + y(i);
    sumx2 = sumx2 + x(i)^2;
    sumxy = sumxy + x(i)*y(i);
end
%Calc slope and intercept
xbar = sumx/n;
ybar = sumy/n;
m = (sumxy-sumx*ybar)/(sumx2-sumx*xbar);
b = ybar - m*xbar;
%Tell user
disp('Regression coeff for the least square line: ');
fprintf(' Slope(m)     = %8.3f\n', m);
fprintf(' Intercept(b) = %8.3f\n', b);
fprintf([' No. of points = %8d\n',n]);
%plt data points as blue circles w/out connecting lines
plot(x,y,'bo');
hold on;
%fit the line
xmin = min(x);
xmax = max(x);
ymin = m*xmin + b;
ymax = m*xmax + b;
%solid red line
plot([xmin xmax],[ymin ymax], 'r-', 'LineWidth',2);
hold off;
title ('\bfLeast-Squares Fit');
xlabel('\bf\itx');
ylabel('\bf\ity');
legend('input data', 'fitted line');
grid on;

%%
% Matrix multiplication for any sizes
A = [0,1,2,3;4,5,6,7;8,9,10,11];
B = [3,1;2,0;1,1;0,2];
dimA = size(A);
dimB = size(B);
if dimA(2) ~= dimB(1)
    disp('Err: Dim Mismatch');
else
    c = zeros(dimA(1),dimB(2));
    for ii = 1:dimA(1)
        for jj = 1:dimB(2)
            c(ii,jj) = dot(A(ii,:),B(:,jj)');
        end
    end
end
disp(c)

%%
%5.9
arr1=[1,2,3,4,5;6,7,8,9,10;11,12,13,14,15]; 
mask = mod(arr1,2) == 0;
arr1(mask) = -arr1(mask);
%(a)arr1 = [1    -2     3    -4     5; -6     7    -8     9   -10;11   -12 13   -14    15]
arr1 = [1,2,3,4;5,6,7,8;9,10,11,12];
arr2 = arr1 <= 5;
arr1(arr2) = 0;
arr1(~arr2) = arr1(~arr2).^2;
%arr1 = [     0     0     0     0;     0    36    49    64;    81   100   121   144]

%%
% 5.11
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
%VECTORIZATION
jj = 0:20;
for ii = 5:10:85
    theta = ii;
    vx0 = v0*cosd(theta);
    vy0 = v0*sind(theta);
    maxtime = -2*vy0/g;
    time = jj*maxtime/20;  
    t = vx0*time;
    r = vy0*time+0.5*g*time.^2;
    %t: array of x positionfor each angle
    %r: array for each y position

    %(x,y)
    %VECTORIZATION
    JJ = 1:21;
    
    x = t(JJ);
    y = r(JJ);
     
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
% 5.14
disp('This program performs a least-sqares fit of an');
disp('input data set to a straght line');    
%read input data
i = 0;
x = [];
y = [];
temp = input('Enter [x y] pair: ');
while isempty(temp) == false
    i = i+1;  
    x(i) = temp(1);
    y(i) = temp(2);
    temp = input('Enter [x y] pair: ');
end
%Accumulate stats
j = size(x);
n = j(2);
sumx = 0;
sumy = 0;
sumx2 = 0;
sumxy = 0;
for i = 1:n
    sumx = sumx + x(i);
    sumy = sumy + y(i);
    sumx2 = sumx2 + x(i)^2;
    sumxy = sumxy + x(i)*y(i);
end
%Calc slope and intercept
xbar = sumx/n;
ybar = sumy/n;
m = (sumxy-sumx*ybar)/(sumx2-sumx*xbar);
b = ybar - m*xbar;
%Tell user
disp('Regression coeff for the least square line: ');
fprintf(' Slope(m)     = %8.3f\n', m);
fprintf(' Intercept(b) = %8.3f\n', b);
fprintf(' No. of points = %8d\n', n);
%plt data points as blue circles w/out connecting lines
plot(x,y,'bo');
hold on;
%fit the line
xmin = min(x);
xmax = max(x);
ymin = m*xmin + b;
ymax = m*xmax + b;
%solid red line
plot([xmin xmax],[ymin ymax], 'r-', 'LineWidth',2);
hold off;
title ('\bfLeast-Squares Fit');
xlabel('\bf\itx');
ylabel('\bf\ity');
legend('input data', 'fitted line');
grid on;
%%
% 5.24
x = input('Enter the x value: ');
while x < 1
    y = log(1/(1-x));
    disp(y)
    x = input('Enter the x value: ');
end
while x >= 1
disp('illegal x value')
break
end
