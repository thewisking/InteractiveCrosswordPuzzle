clear
clc
%recall the Instructions function displaying the crossword 
%instructions
disp(Instructions)
function[Instructions] = Instructions()
%creates a function that stores the instruction.txt
%file within a vector
Instructions=importdata('CrosswordInstructions.txt');
end
