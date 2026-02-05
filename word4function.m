%this function inserts the 4th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word4function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(4,8)=char(79);
crosswordPuzzle(4,9)=char(84);
crosswordPuzzle(4,10)=char(72);
crosswordPuzzle(4,11)=char(69);
crosswordPuzzle(4,12)=char(82);
crosswordPuzzle(4,13)=char(87);
crosswordPuzzle(4,14)=char(73);
crosswordPuzzle(4,15)=char(83);
crosswordPuzzle(4,16)=char(69);
end