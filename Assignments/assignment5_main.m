% Assignment 5 User defined functions--Main driver
%6.1 Script files are a collection of Matlab statements with all variables
%sharing the same workspace. Matlab functions are special script files that
%has its own workspace and thus have variables independent from the one in
%the main workspace.

%6.3 Pass by mechanism prevents the function from modifying input
%variables.On the other hand, the feature is time consuming because the
%computer need to keep a copy of the variables of the caller function.


%%
%6.6 Fahrenheit to Celsius
f_to_c(32)
%%
%6.7 Celsius to Fahrenheit
c_to_f(100)
id = c_to_f(f_to_c(345)) == 345;
whos("id")
%%
%Example 6.4--random0(m,n) test commands
seed(1024)
random0(4)
random0(4)
seed(1024)
random0(4)
arr=random0(1,100000)
mean(arr)
std(arr)
histogram(arr,10)
title('\bfHistogram of the Output of random0');
xlabel('Bin');
ylabel('Count');
%%
%6.16
seed(11)
arr = random0(1,100000);
tstart = tic;
ssort(arr);
telapsed = toc(tstart);
fprintf('time for ssort(arr) is %8.4f seconds.\n',telapsed);
%takes about 10.2 seconds for ssort(arr)
tstart = tic;
sort(arr);
telapsed = toc(tstart);
fprintf('time for sort(arr) is %8.4f seconds.\n',telapsed);
%time for ssort(arr) is   0.0026 seconds

%%
% 6.17
seed(11)
arr = random0(1,10000);
tstart = tic;
ssort(arr);
telapsed = toc(tstart);
fprintf('time for ssort(arr) is %8.4f seconds.\n',telapsed);
%time for ssort(arr) is   0.1012 seconds.
tstart = tic;
sort(arr);
telapsed = toc(tstart);
fprintf('time for sort(arr) is %8.4f seconds.\n',telapsed);
%time for sort(arr) is   0.0004 seconds.
%%
seed(11)
arr = random0(1,100000);
tstart = tic;
ssort(arr);
telapsed = toc(tstart);
fprintf('time for ssort(arr) is %8.4f seconds.\n',telapsed);
%time for ssort(arr) is  10.2652 seconds.
tstart = tic;
sort(arr);
telapsed = toc(tstart);
fprintf('time for sort(arr) is %8.4f seconds.\n',telapsed);
%time for sort(arr) is   0.0026 seconds.
%%
seed(11)
arr = random0(1,200000);
tstart = tic;
ssort(arr);
telapsed = toc(tstart);
fprintf('time for ssort(arr) is %8.4f seconds.\n',telapsed);
%time for ssort(arr) is  40.6428 seconds.
tstart = tic;
sort(arr);
telapsed = toc(tstart);
fprintf('time for sort(arr) is %8.4f seconds.\n',telapsed);
%time for sort(arr) is   0.0051 seconds.

%%
i = 1;
while true
    i = i+1;

for ii = i
    disp(ii)
  
end
end