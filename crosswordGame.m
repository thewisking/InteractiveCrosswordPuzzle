%This code belongs to a crossword game. This is a projct for student
%a1823593 wesam aldiab. The code will result in an error if the following
%files are not in the same folder (or path) as this program:
%clus.txt     CrosswordInstructions.txt     CrosswordWords.txt

%clear command window and workspace
clear
clc

%begin to record how long the user requires to finish the game
time = clock;
%Recall the function read_and_display to read and display the file
%CrosswordInstructions.txt
read_and_display("CrosswordInstructions.txt")

%ask the user if he is willing to participate in the game
choice = input("Do you agree to participate in this \ngame? Remember,theres no going back! (yes/no)\n", "s");
%clear the command window
clc
%use an if statement to see if the user declined participation
if choice == "no" || choice == "No" || choice == "NO" || choice == "nO"
    %set his choice as 1.
    choice = 1;
    %print a text forcing the user to participate
    fprintf(['The thing is im not really giving you a choice.\n', ...
             'You will play! :3 Or I will lock your MATLAB forever. ٤:\n'])
    %use the pause function
    pause(8)
end

%clear the command window
clc
%recall the crosswordPuzzle function to save the empty crossword within a
%vector CurrentPuzzle
CurrentPuzzle = crosswordPuzzle;
%display the crossword saved in the vector CurrentPuzzle
disp(CurrentPuzzle)
%Recall the function read_and_display to read and display the file
%Clues.txt
read_and_display("clues.txt")

%set the gameover to 0 where 0 is false and 1 is true
gameover = 0;
%save the empty puzzle to the vector correctPuzzle
correctPuzzle = crosswordPuzzle;
%use a for loop to build the complete crossword by concatenation
for i = [1:14]
    %recall the insertword function to insert word i within
    %the crosswordPuzzle
    correctPuzzle = insertword(correctPuzzle, i);
    %display the crosswordPuzzle
end

%use the while loop to repeat the code until gameover is euqal to 1 where
%1 is true and 0 is false
while ~(gameover == 1)
    %print the options the user can choose
    fprintf(['Please Eneter the corresponding command number. \ n' ...
                 '1.Check if my word is correct.\n', ...
                 '2.Display the current crossword.\n', ...
                 '3.Display the clues.\n', ...
                 '4.Display the instructions.\n', ...
                 '5.I would like to give up.\n', ...
             '6.Clear the command menu.\n']);
    %ask the user for his input, which is one of the options whilst giving a
    %secret easter egg
    choice2 = input('57.  65 78 83 69 82 83\n');

    %use a switch statement to execute the option the user chose
    switch choice2
        case 1
            %ask the user for the word he wants to check
            n = input("Enter the word number you wish to check: ");
            %recall Check_Word(n) function to ask the user for a word and check
            %if it is true and save the result in the vector result
            result = Check_Word(n);
            %clear the command window
            clc
            %display the result. If the word the user chose is true or false
            disp(result)

            %use an if statement to check if the result is true
            if result == "true"
                %insert the correct word within the current puzzle
                CurrentPuzzle = insertword(CurrentPuzzle, n);
                %display the new puzzle contianing the correct word
                disp(CurrentPuzzle)
            end

            %check if the crossword is complete
            if CurrentPuzzle == correctPuzzle
                %change gameover to 1 where 0 is fale and 1 is true
                gameover = 1;
            end

        case 2
            %display the current crossword
            disp(CurrentPuzzle)

        case 3
            %Recall the function read_and_display to read and display the file
            %Clues.txt
            read_and_display("clues.txt")

        case 4
            %Recall the function read_and_display to read and display the file
            %CrosswordInstructions.txt
            read_and_display("CrosswordInstructions.txt")

        case 5
            %use an if statement to check if choice is 1 where 1 is true and 0
            %is false. This determines if the user agreed to play the game
            if choice == 1
                %clear the command window
                clc
                %print a text saying the user cannot give up
                fprintf(['I told you earlier; you dont have a choice.\n', ...
                         'you will complete the puzzle even if it kills you.'])
                %use the pause function
                pause(8)
                %clear the command window
                clc
            else
                %set choice to 1
                choice = 1;
                %clear the command window
                clc
                %print a text saying the user cannot give up
                fprintf(['The thing is im not really giving you a choice.\n', ...
                         'You will play! :3 Or I will lock your MATLAB forever. ٤:\n'])
                %use the pause function
                pause(8)
                %clear the command window
                clc
            end

        case 6
            clear the command window
            clc

        case 9
            %clear the command window
            clc
            %print a text
            fprintf('CONGRATS! You figured the easter egg out! or did you? :v.\n')
            %ask the user for the easter egg word
            secretword = input('Enter the word if you have figured it out: ', 's');

            %use an if statement to see if the user's is the same one
            if secretword == 'ANSWERS'
                %clear the command window
                clc
                %print a text
                fprintf('You have ten seconds. The clock is ticing!٤:\n')
                %display the answers
                disp(answers)
                %use the pause function
                pause(10)
                %clear the command window
                clc
            else
                %print a text
                fprintf('Do not come back unless you figure it out!')
            end

        case 57
            %clear the command window
            clc
            %print a text
            fprintf(['This number represents another. \ n' ...
                     'Can you figure out what the other number is?'])
            %use the pause function
            pause(8)
            %clear the command window
            clc
    end

end

%end recording how long the user takes to finish the game and save the
%amount of time in seconds in the vector time.
time = etime(clock, time);
%print a text stating how long the user took to finish the game
fprintf('Congratulations, you won! it only took you %0.00f seconds\n', time)

%This function createsa crossword as a two dimension 16*16 array
function [crosswordPuzzle] = crosswordPuzzle
    crosswordPuzzle = [
                     00 00 00 00 00 00 00 49 48 00 00 00 00 00 49 char(50) %1
                     00 00 00 00 00 00 00 00 02 00 51 00 00 00 00 02 %2
                     00 00 00 00 00 00 00 00 02 00 02 00 00 00 00 02 %3
                     00 00 00 00 53 00 52 02 02 02 02 02 02 02 02 02 %4
                     00 00 54 00 02 00 00 00 02 00 02 00 00 55 00 02 %5
                     00 00 02 00 02 00 00 00 02 00 02 00 00 02 00 02 %6
                     00 00 02 00 02 56 02 02 02 02 02 02 02 02 00 00 %7
                     57 02 02 02 02 00 00 00 02 00 02 00 00 02 00 00 %8
                     00 00 02 00 50 00 49 02 02 00 00 00 00 02 00 00 %9
                     49 49 02 02 02 49 51 00 02 00 00 00 00 02 00 00 %10
                     00 00 00 00 02 00 02 00 02 00 00 00 00 00 00 00 %11
                     00 00 00 00 02 00 02 00 02 00 00 00 00 00 00 00 %12
                     00 49 52 02 02 02 02 02 02 02 00 00 00 00 00 00 %13
                     00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 %14
                     00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 %15
                     00 00 00 00 00 00 02 00 02 00 00 00 00 00 00 00 %16
    %1 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16
                     ];
end

%this function imports the file CrosswordWords.txt and saves in within
%a vector called answers
function [answers] = answers
    % reads the answers file and returns a vector of strings in words.
    %read in character arrays
    answersText = fileread('CrosswordWords.txt');
    %split the text array into words
    answersWords = splitlines(answersText);
    %build the dictionary from a text array
    answers = []; %empty array

    for i = [1:14]
        %concatenate the string onto the end of the answers
        answers = [answers string(answersWords(i))];
    end

end

%Given a number n, this function asks the user for a word and checks if the
%word is the correct word corresponding the number it has been given
function [result] = Check_Word(n)
    %recall the function answers and then save it to the vector words
    words = answers;
    %ask the user for a word as a string and save it in userword
    userword = input("Enter the word you wish to check: ", "s");

    %use an if statement to check if the word the user has given is the correct
    %word for the corresponding number
    if userword == words(n)
        %set the result to true
        result = "true";
    else
        %set the result to false
        result = "false";
    end

end

%this function unites the wordfunctions 1:14 given the number of word n and
%the current crosswordPuzzle
function [crosswordPuzzle] = insertword(crosswordPuzzle, n)
    %use a switch staement to check which case to go with
    switch n
        case 1
            %recall the function word1function given the current crossword
            crosswordPuzzle = word1function(crosswordPuzzle);
        case 2
            %recall the function word2function given the current crossword
            crosswordPuzzle = word2function(crosswordPuzzle);
        case 3
            %recall the function word3function given the current crossword
            crosswordPuzzle = word3function(crosswordPuzzle);
        case 4
            %recall the function word4function given the current crossword
            crosswordPuzzle = word4function(crosswordPuzzle);
        case 5
            %recall the function word5function given the current crossword
            crosswordPuzzle = word5function(crosswordPuzzle);
        case 6
            %recall the function word6function given the current crossword
            crosswordPuzzle = word6function(crosswordPuzzle);
        case 7
            %recall the function word7function given the current crossword
            crosswordPuzzle = word7function(crosswordPuzzle);
        case 8
            %recall the function word8function given the current crossword
            crosswordPuzzle = word8function(crosswordPuzzle);
        case 9
            %recall the function word9function given the current crossword
            crosswordPuzzle = word9function(crosswordPuzzle);
        case 10
            %recall the function word10function given the current crossword
            crosswordPuzzle = word10function(crosswordPuzzle);
        case 11
            %recall the function word11function given the current crossword
            crosswordPuzzle = word11function(crosswordPuzzle);
        case 12
            %recall the function word12function given the current crossword
            crosswordPuzzle = word12function(crosswordPuzzle);
        case 13
            %recall the function word13function given the current crossword
            crosswordPuzzle = word13function(crosswordPuzzle);
        case 14
            %recall the function word14function given the current crossword
            crosswordPuzzle = word14function(crosswordPuzzle);
    end

end

%this function reads and displays a text file
function [txtfile] = read_and_display(txtfile)
    %stores the text file within a vector
    read = importdata(txtfile);
    %display the vector
    display(read)
end

%this function inserts the 1st word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word1function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(9, 8) = char(73);
    crosswordPuzzle(9, 9) = char(70);
end

%this function inserts the 2nd word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word2function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(10, 5) = char(68);
    crosswordPuzzle(11, 5) = char(73);
    crosswordPuzzle(12, 5) = char(83);
    crosswordPuzzle(13, 5) = char(80);
end

%this function inserts the 3rd word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word3function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(3, 11) = char(76);
    crosswordPuzzle(4, 11) = char(69);
    crosswordPuzzle(5, 11) = char(78);
    crosswordPuzzle(6, 11) = char(71);
    crosswordPuzzle(7, 11) = char(84);
    crosswordPuzzle(8, 11) = char(72);
end

%this function inserts the 4th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word4function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(4, 8) = char(79);
    crosswordPuzzle(4, 9) = char(84);
    crosswordPuzzle(4, 10) = char(72);
    crosswordPuzzle(4, 11) = char(69);
    crosswordPuzzle(4, 12) = char(82);
    crosswordPuzzle(4, 13) = char(87);
    crosswordPuzzle(4, 14) = char(73);
    crosswordPuzzle(4, 15) = char(83);
    crosswordPuzzle(4, 16) = char(69);
end

%this function inserts the 5th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word5function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(5, 5) = char(69);
    crosswordPuzzle(6, 5) = char(76);
    crosswordPuzzle(7, 5) = char(83);
    crosswordPuzzle(8, 5) = char(69);
end

%this function inserts the 6th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word6function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(6, 3) = char(87);
    crosswordPuzzle(7, 3) = char(72);
    crosswordPuzzle(8, 3) = char(73);
    crosswordPuzzle(9, 3) = char(76);
    crosswordPuzzle(10, 3) = char(69);
end

%this function inserts the 7th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word7function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(6, 14) = char(73);
    crosswordPuzzle(7, 14) = char(78);
    crosswordPuzzle(8, 14) = char(80);
    crosswordPuzzle(9, 14) = char(85);
    crosswordPuzzle(10, 14) = char(84);
end

%this function inserts the 8th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word8function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(7, 7) = char(70);
    crosswordPuzzle(7, 8) = char(85);
    crosswordPuzzle(7, 9) = char(78);
    crosswordPuzzle(7, 10) = char(67);
    crosswordPuzzle(7, 11) = char(84);
    crosswordPuzzle(7, 12) = char(73);
    crosswordPuzzle(7, 13) = char(79);
    crosswordPuzzle(7, 14) = char(78);
end

%this function inserts the 9th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word9function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(8, 2) = char(83);
    crosswordPuzzle(8, 3) = char(73);
    crosswordPuzzle(8, 4) = char(90);
    crosswordPuzzle(8, 5) = char(69);
end

%this function inserts the 10th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word10function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(2, 9) = char(82);
    crosswordPuzzle(3, 9) = char(69);
    crosswordPuzzle(4, 9) = char(84);
    crosswordPuzzle(5, 9) = char(85);
    crosswordPuzzle(6, 9) = char(82);
    crosswordPuzzle(7, 9) = char(78);
    crosswordPuzzle(8, 9) = char(32);
    crosswordPuzzle(9, 9) = char(70);
    crosswordPuzzle(10, 9) = char(85);
    crosswordPuzzle(11, 9) = char(78);
    crosswordPuzzle(12, 9) = char(67);
    crosswordPuzzle(13, 9) = char(84);
    crosswordPuzzle(14, 9) = char(73);
    crosswordPuzzle(15, 9) = char(79);
    crosswordPuzzle(16, 9) = char(78);
end

%this function inserts the 11th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word11function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(10, 3) = char(69);
    crosswordPuzzle(10, 4) = char(78);
    crosswordPuzzle(10, 5) = char(68);
end

%this function inserts the 12th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word12function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(2, 16) = char(66);
    crosswordPuzzle(3, 16) = char(82);
    crosswordPuzzle(4, 16) = char(69);
    crosswordPuzzle(5, 16) = char(65);
    crosswordPuzzle(6, 16) = char(75);
end

%this function inserts the 13th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word13function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(11, 7) = char(83);
    crosswordPuzzle(12, 7) = char(87);
    crosswordPuzzle(13, 7) = char(73);
    crosswordPuzzle(14, 7) = char(84);
    crosswordPuzzle(15, 7) = char(67);
    crosswordPuzzle(16, 7) = char(72);
end

%this function inserts the 14th word within the given crosswordPuzzle
%2-dimention array
function [crosswordPuzzle] = word14function(crosswordPuzzle)
    %change the specific letter located at x,y within the array into a letter
    %refer to https://en.wikipedia.org/wiki/List_of_Unicode_characters for more
    %info
    crosswordPuzzle(13, 4) = char(70);
    crosswordPuzzle(13, 5) = char(80);
    crosswordPuzzle(13, 6) = char(82);
    crosswordPuzzle(13, 7) = char(73);
    crosswordPuzzle(13, 8) = char(78);
    crosswordPuzzle(13, 9) = char(84);
    crosswordPuzzle(13, 10) = char(70);
end
