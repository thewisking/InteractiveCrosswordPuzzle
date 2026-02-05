%this function inserts the 1st word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word1function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(9,8)=char(73);
crosswordPuzzle(9,9)=char(70);
end