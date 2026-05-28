

function [merged] = merge(arr1,arr2)
%MERGE Combine two arrays into one array
[merged] = zeros(length(arr1)+length(arr2));
if length(arr1) == 0
    merged = arr2;
elseif length(arr2) == 0
    merged = arr1;
elseif arr1(1) <= arr2(1)
    merged = [arr1(1), merge(arr1(2:end), arr2)];
    %arr1(1) = [];
else
    merged = [arr2(1), merge(arr1, arr2(2:end))];
    %arr2(1) = [];
end
end