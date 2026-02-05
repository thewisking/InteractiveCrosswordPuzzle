
clear
clc
%recall the DisplayCrossword function displaying the crossword
xCrossword()
function[crossword] = xCrossword()
%creates a function that displays the crossword image
%whenever  needed.
ImageData=imread('crossword.png');
imshow(uint8(ImageData));
end
