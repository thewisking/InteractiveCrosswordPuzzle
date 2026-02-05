%this function inserts the 9th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word9function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(8,2)=char(83);
crosswordPuzzle(8,3)=char(73);
crosswordPuzzle(8,4)=char(90);
crosswordPuzzle(8,5)=char(69);
end