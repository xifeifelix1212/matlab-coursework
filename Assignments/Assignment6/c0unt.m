function [num] = c0unt(arr,target)
%COUNT count the number of elements in the array equal to the target value
%   going through the elements one by one
%   going through elements in the remaining array
%   return zero if no elements

if length(arr) == 0
    num = 0;
else
    
    num = (target == arr(1))+c0unt(arr(2:end),target);
end