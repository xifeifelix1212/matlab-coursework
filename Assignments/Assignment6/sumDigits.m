function [sum] = sumDigits(num)
%SUMDIGITS adding each digit of the integer input together
%   Detailed explanation goes here
num = floor(num);
digit = floor(log(num)/log(10));
if digit <= 0
    sum = num;
else

sum = mod(num,10)+sumDigits(floor(num/10));

end
end

