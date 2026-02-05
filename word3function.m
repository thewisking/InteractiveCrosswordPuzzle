%this function inserts the 3rd word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word3function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(3,11)=char(76);
crosswordPuzzle(4,11)=char(69);
crosswordPuzzle(5,11)=char(78);
crosswordPuzzle(6,11)=char(71);
crosswordPuzzle(7,11)=char(84);
crosswordPuzzle(8,11)=char(72);
end