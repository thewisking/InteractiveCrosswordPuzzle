%clear command window and workspace
clear
clc
%this test drive builds a full crossword by concatenation showing the full
%puzzle and then displays 14 seperate puzzles each contianing one word.
%This acts as a test drive for word functions 1 to 14


%recall the crosswordPuzzle function to save the empty crossword within a
%vector crosswordPuzzle
crosswordPuzzle=crosswordPuzzle;
%use a for loop to build the complete crossword by concatenation
for i=[1:14]
    %recall the insertword function to insert word i within
    %the crosswordPuzzle
crosswordPuzzle=insertword(crosswordPuzzle, i);
end
%display the crosswordPuzzle
disp(crosswordPuzzle)

%use a for loop to insert each word on its own
for i=[1:14]
    %recall the insertword function to insert word i within
    %the crossword
crossword=insertword(crosswordPuzzle, i);
    %display the crosswordPuzzle
disp(crossword)
end