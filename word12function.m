%this function inserts the 12th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word12function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(2,16)=char(66);
crosswordPuzzle(3,16)=char(82);
crosswordPuzzle(4,16)=char(69);
crosswordPuzzle(5,16)=char(65);
crosswordPuzzle(6,16)=char(75);
end