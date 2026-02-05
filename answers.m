%this function imports the file CrosswordWords.txt and saves in within
%a vector called answers
function[answers]=answers
% reads the answers file and returns a vector of strings in words.
%read in character arrays
answersText=fileread('CrosswordWords.txt'); 
%split the text array into words
answersWords=splitlines(answersText); 
%build the dictionary from a text array
answers=[]; %empty array
for i=[1:14]   
    %concatenate the string onto the end of the answers   
    answers=[answers string(answersWords(i))];
end
end
