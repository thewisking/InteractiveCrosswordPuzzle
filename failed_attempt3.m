clear
clc
%recall the clues function displaying the crossword 
%clues
disp(clues)
function[clues] = clues
%creates a function that stores the clues.txt
%file within a vector
clues=importdata('clues.txt');
end
