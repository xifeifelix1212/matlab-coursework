%Assignment 6 Recursive functions 
%Felix Xi
%%
%isPalindrome
disp(isPalindrome(''))
disp(isPalindrome('a'))
disp(isPalindrome('aa'))
disp(isPalindrome('aaba'))
disp(isPalindrome('tacocat'))
%%
%sumDigits
disp(sumDigits(56))
disp(sumDigits(223))
disp(sumDigits(1000))
%%
%c0unt  <--avoiding name conflict with count
disp(c0unt([1,2,4,1,2,1],1))
disp(c0unt([1,2,4,1,2,1],2))
disp(c0unt([1,2,4,1,2,1],4))
disp(c0unt([1,2,4,1,2,1],9000))
%%
%merge
disp(merge([2,5,6],[1,6,7,10]))
disp(merge([1,3,5,7,9],[2,4,6]))
disp(merge([],[4,7,10]))