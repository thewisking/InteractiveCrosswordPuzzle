%this function inserts the 11th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word11function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(10,3)=char(69);
crosswordPuzzle(10,4)=char(78);
crosswordPuzzle(10,5)=char(68);
end