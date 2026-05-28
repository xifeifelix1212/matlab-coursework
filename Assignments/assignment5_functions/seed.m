function seed(new_seed)
%SEED Set new seed for function RANDOM0
% Function SEED sets a new seed for function
% RANDOM0. The new seed should be a positive
% integer.
% Define variables:
% ISEED -- Random number seed (global)
% new_seed -- New seed
% Declare globl values
global ISEED % Seed for random number generator
% Check for a legal number of input arguments.
narginchk(1,1);
% Save seed
new_seed = round(new_seed);
ISEED = abs(new_seed);
end