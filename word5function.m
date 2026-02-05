%this function inserts the 5th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word5function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(5,5)=char(69);
crosswordPuzzle(6,5)=char(76);
crosswordPuzzle(7,5)=char(83);
crosswordPuzzle(8,5)=char(69);
end