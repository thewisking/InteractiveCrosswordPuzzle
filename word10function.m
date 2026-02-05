%this function inserts the 10th word within the given crosswordPuzzle
%2-dimention array
function[crosswordPuzzle]=word10function(crosswordPuzzle)
%change the specific letter located at x,y within the array into a letter
%refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
%info
crosswordPuzzle(2,9)=char(82);
crosswordPuzzle(3,9)=char(69);
crosswordPuzzle(4,9)=char(84);
crosswordPuzzle(5,9)=char(85);
crosswordPuzzle(6,9)=char(82);
crosswordPuzzle(7,9)=char(78);
crosswordPuzzle(8,9)=char(32);
crosswordPuzzle(9,9)=char(70);
crosswordPuzzle(10,9)=char(85);
crosswordPuzzle(11,9)=char(78);
crosswordPuzzle(12,9)=char(67);
crosswordPuzzle(13,9)=char(84);
crosswordPuzzle(14,9)=char(73);
crosswordPuzzle(15,9)=char(79);
crosswordPuzzle(16,9)=char(78);
end