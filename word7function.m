%this function inserts the 7th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word7function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(6,14)=char(73);
crosswordPuzzle(7,14)=char(78);
crosswordPuzzle(8,14)=char(80);
crosswordPuzzle(9,14)=char(85);
crosswordPuzzle(10,14)=char(84);
end