%Given a number n, this function asks the user for a word and checks if the
%word is the correct word corresponding the number it has been given
function[result]= Check_Word(n)
%recall the function answers and then save it to the vector words
words=answers;
%ask the user for a word as a string and save it in userword
userword=input("Enter the word you wish to check: ", "s");

%use an if statement to check if the word the user has given is the correct
%word for the corresponding number
    if userword==words(n)
        %set the result to true
        result="true";
    else
        %set the result to false
        result="false";
    end
end