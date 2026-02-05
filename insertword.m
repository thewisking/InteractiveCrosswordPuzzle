%this function unites the wordfunctions 1:14 given the number of word n and
%the current crosswordPuzzle
function[crosswordPuzzle]=insertword(crosswordPuzzle, n)
%use a switch staement to check which case to go with
switch n
    case 1
%recall the function word1function given the current crossword
crosswordPuzzle=word1function(crosswordPuzzle);
    case 2
%recall the function word2function given the current crossword
crosswordPuzzle=word2function(crosswordPuzzle);    
    case 3
%recall the function word3function given the current crossword
crosswordPuzzle=word3function(crosswordPuzzle);    
    case 4
%recall the function word4function given the current crossword
crosswordPuzzle=word4function(crosswordPuzzle);    
    case 5
%recall the function word5function given the current crossword
crosswordPuzzle=word5function(crosswordPuzzle);    
    case 6
%recall the function word6function given the current crossword
crosswordPuzzle=word6function(crosswordPuzzle);    
    case 7
%recall the function word7function given the current crossword
crosswordPuzzle=word7function(crosswordPuzzle);    
    case 8
%recall the function word8function given the current crossword
crosswordPuzzle=word8function(crosswordPuzzle);    
    case 9
%recall the function word9function given the current crossword
crosswordPuzzle=word9function(crosswordPuzzle);    
    case 10
%recall the function word10function given the current crossword
crosswordPuzzle=word10function(crosswordPuzzle);    
    case 11
%recall the function word11function given the current crossword
crosswordPuzzle=word11function(crosswordPuzzle);    
    case 12
%recall the function word12function given the current crossword
crosswordPuzzle=word12function(crosswordPuzzle);    
    case 13
%recall the function word13function given the current crossword
crosswordPuzzle=word13function(crosswordPuzzle);      
    case 14
%recall the function word14function given the current crossword
crosswordPuzzle=word14function(crosswordPuzzle);
end
end
