%this function inserts the 6th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word6function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(6,3)=char(87);
crosswordPuzzle(7,3)=char(72);
crosswordPuzzle(8,3)=char(73);
crosswordPuzzle(9,3)=char(76);
crosswordPuzzle(10,3)=char(69);
end