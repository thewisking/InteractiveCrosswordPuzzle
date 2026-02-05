%clear command window and workspace
clear
clc

%asj the user for the number of word he wishes to check
n=input("Enter the word number you wish to check: ");
%recall Check_Word(n) function to ask the user for a word and check
%if it is true and save the result in the vector result
result=Check_Word(n);
%display the vector result
disp(result)