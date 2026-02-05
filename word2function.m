%this function inserts the 2nd word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word2function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(10,5)=char(68);
crosswordPuzzle(11,5)=char(73);
crosswordPuzzle(12,5)=char(83);
crosswordPuzzle(13,5)=char(80);
end