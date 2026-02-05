%this function reads and displays a text file
function [ txtfile ] = read_and_display(txtfile)
%stores the text file within a vector
read=importdata(txtfile);
%display the vector
display(read)
end
