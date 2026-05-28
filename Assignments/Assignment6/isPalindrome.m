function [boolean] = isPalindrome(word)
%ISPALINDROME determines if a string could be read in reverse

if length(word) <= 1
    boolean = true;

else
    boolean = word(1) == word(end)&&isPalindrome(word(2:(end-1)));

end

end

