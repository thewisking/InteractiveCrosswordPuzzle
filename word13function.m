%this function inserts the 13th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word13function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(11,7)=char(83);
crosswordPuzzle(12,7)=char(87);
crosswordPuzzle(13,7)=char(73);
crosswordPuzzle(14,7)=char(84);
crosswordPuzzle(15,7)=char(67);
crosswordPuzzle(16,7)=char(72);
end