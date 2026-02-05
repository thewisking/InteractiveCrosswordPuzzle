%this function inserts the 14th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word14function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(13,4)=char(70);
crosswordPuzzle(13,5)=char(80);
crosswordPuzzle(13,6)=char(82);
crosswordPuzzle(13,7)=char(73);
crosswordPuzzle(13,8)=char(78);
crosswordPuzzle(13,9)=char(84);
crosswordPuzzle(13,10)=char(70);
end