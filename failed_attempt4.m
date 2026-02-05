clear
clc
%recall the DisplayCrossword function displaying the crossword
DisplayCrossword()
%recall the Instructions function displaying the crossword 
%instructions
disp(Instructions)
%recall the clues function displaying the crossword clues
disp(clues)
n=input("Enter the word number you wish to check: ");
CorrectWords=CorrectWords2(n);
disp(CorrectWords)
function[Instructions] = Instructions()
%creates a function that stores the instruction.txt
%file within a vector
Instructions=importdata('CrosswordInstructions.txt');
end
function[clues] = clues
%creates a function that stores the clues.txt
%file within a vector
clues=importdata('clues.txt');
end
function[CorrectWords]= CorrectWords2(n)
words=CrosswordWords(n);
userwords=input("Enter the word you wish to check: ", "s");
    if userwords==words(n) 
    CorrectWords="true";
    else CorrectWords="false";
    end
end
function[crossword] = DisplayCrossword()
%creates a function that displays the crossword image
%whenever  needed.
ImageData=imread("crossword.png");
imshow(uint8(ImageData));
end
function[words]=CrosswordWords(n)
words(n)=importdata('CrosswordWords.txt');
end
