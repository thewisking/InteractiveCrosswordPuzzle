%this function inserts the 8th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word8function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(7,7)=char(70);
crosswordPuzzle(7,8)=char(85);
crosswordPuzzle(7,9)=char(78);
crosswordPuzzle(7,10)=char(67);
crosswordPuzzle(7,11)=char(84);
crosswordPuzzle(7,12)=char(73);
crosswordPuzzle(7,13)=char(79);
crosswordPuzzle(7,14)=char(78);
end