%%assignment1 
% Felix Xi

%%a.  Manually (do not use any built in functions) compute the cross product: v1 X v2, where v1 = [3, 4, 5] and v2 = [7, 8, 9]

%v1=[3,4,5]
%v2=[7,8,9]
%%v1 cross v2: [-4, 8, -4]
v1crossv2 = [4*9-8*5, 5*7-3*9, 3*8-4*7];
%%b. Using only dot products, construct the result of the multiplication of the two Matrices: B*A , where A = [1 0 3; 4 5 0] and B = [1 0; 0 2; 1 0]
B = [1 0; 0 2; 1 0]; 
A = [1 0 3; 4 5 0];
%compute B*A using dot product
BA = [dot([1,0],[1,4]),dot([1,0],[0,5]),dot([1,0],[3,0]);dot([0,2],[1,4]),dot([0,2],[0,5]),dot([0,2],[3,0]);dot([1,0],[1,4]),dot([1,0],[0,5]),dot([1,0],[3,0])];
%%2.1 Answer the following questions for the array shown.
array1 = [0.0,0.5,2.1,-3.5,5.0;
-0.1,-1.2,-6.6,1.1,3.4;
1.2,0.1,0.5,-0.4,1.3;
1.1,5.1,0,1.4,-2.1];
size(array1)
array1(1,4)
array1(9)
array1(:,1:2:4)
array1([1 3],[end-1 end])
%(a) What is the size of array1? Answer: 4 5
%(b) What is the value of array1(1,4)? Answer -3.5
%(c) What is the value of array1(9)? Answer 2.1
%(d) What is the size and value of array1(:,1:2:4)?
%Answer
%0    2.1000
%-0.1000   -6.6000
%1.2000    0.5000
%1.1000         0
%(e) What is the size and value of array1([1 3],[end-1 end])?
%Answer
%-3.5000    5.0000
%-0.4000    1.3000
%%2.2 Are the following MATLAB variable names legal or illegal? Why?
%"dog1" legal
%"1dog" illegal
%"dogs&cats" illegal
%"Do_you_know_the_way_to_san_jose" legal
%" _help" illegal
%"What's_up?" illegal
%%
% 2.3 Determinethesizeandcontentsofthefollowingarrays.Notethatthelaterarrays may depend on the definitions of arrays defined earlier in this exercise.
a = 2:3:12
b = [a' a' a']
size(b)
c = b(1:2:3,1:2:3)
d = a(2:4) + b(2,:)
w = [zeros(1,3) ones(3,1)' 3:5']
b([1 3],2) = b([3 1],2)
e = 1:-1:5
size(a)
size(b)
size(c)
size(d)
size(w)
size(e)
%% 2.4 Assume that array array1 is defined as shown, and determine the contents of the following subarrays:
array1 = [2.2,0,-2.1,-3.5,6;0,-3,-5.6,2.8,2.3;2.1,0.5,0.1,-0.4,5.3;-1.4,7.2,-2.6,1.1,-3]
array1(4,:)%(a)
array1(:,4)%(b)
array1(1:2:3,[3 3 4])%(c)
array1([3 3],:)%(d)
%% 2.5 Assume that value has been initialized to 10 p, and determine what is printed out by each of the following statements.
value = 10*pi
disp (['value = ' num2str(value)])

disp (['value = ' int2str(value)])

fprintf('value = %e\n',value)

fprintf('value = %f\n',value)

fprintf('value = %g\n',value) 

fprintf('value = %12.4f\n',value)
%% 2.6 Assume that a, b, c, and d are defined as follows, and calculate the results of the following operations if they are legal. If an operation is illegal, explain why.
a = [2,1;-1,4]
b = [-1,3;0,2]
c = [2;1]
d = eye(2)

result = a+b
result = a*d
result = a .*d
result = a*c
result = a.*c
result = a\b
result = a.\b
result = a.^b
%% 2.7 Evaluate each of the following expressions.

12 / 5 + 4

(12 / 5) + 4

12 / (5 + 4)

3 ^ 2 ^ 3

3 ^ (2 ^ 3)

(3 ^ 2) ^ 3

round(-12/5) + 4

ceil(-12/5) + 4

floor(-12/5) + 4
%% 2.10 Solve the following system of simultaneous equations for x
array1 = [-2,5,2,3,4,-1;2,-1,-5,-2,6,4;-1,6,-4,-5,3,-1;4,3,-6,-5,-2,-2;-3,6,4,2,-5,4;2,4,4,4,5,-4];
b = [-3,1,-6,10,-6,-2]' ;
x = (inv(array1)*b)';
fprintf('x1 = %f,x2 = %f,x3 = %f,x4 = %f,x5 = %f,x6 = %f\n', x(1),x(2),x(3),x(4),x(5),x(6))
%%
%%2.15 Calculating the distance between any two points in R3
%obtain the data for the first and second point 
point1 = input('what is your first point? example: [1,1,1] ')
point2 = input('what is your second point? example: [2,2,2]')
%calculate the vector formed by the two points
vector = [point2(1)-point1(1),point2(2)-point1(2),point2(3)-point1(3)]
%calculate the length of the vector
d = (vector(1)^2+vector(2)^2+vector(3)^2)^0.5

%% Calculate the angle between two vectors
%by the definition of dot product, for u = [a,b] u dot u = (a*a+b*b). Thus,|u|^2 = u dot u
%get vector one and two
u = input('what is your first vector? example: [0,1]')

v = input('what is your second vector? example: [0,1]')

%calculate the cosine of the angle
cosine_theta = dot(u,v)/(dot(u,u)*dot(v,v))^0.5
%calculate the angle
theta = acosd(cosine_theta)
