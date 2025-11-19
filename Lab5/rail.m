% 23BIT064, Exp5 (i) Railfence
% Implement a programme for Railfence
clc; clear; close all;

plaintext = "darshanprajapati";
plaintext = lower(char(plaintext)); % convert to char array

lent = length(plaintext);

% Encryption Rail Fence with 2 rails 
rail1 = plaintext(1:2:end);  
rail2 = plaintext(2:2:end); 
citext = [rail1 rail2];      % concatenation

disp("Plaintext  = " + string(plaintext));
disp("Ciphertext = " + string(citext));

% Decryption
len1 = ceil(lent/2); 
len2 = floor(lent/2);

rail1 = citext(1:len1);
rail2 = citext(len1+1:end);

plainreceived = char(zeros(1,lent)); % allocate empty chars
plainreceived(1:2:end) = rail1;
plainreceived(2:2:end) = rail2;

disp("Decrypted  = " + string(plainreceived));
