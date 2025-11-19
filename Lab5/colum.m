% 23BIT064, Exp5 (ii) Columnar
% Implement a programme for Columnar Cipher
% This is based on write row wise and read column wise

clc; clear; close all;

plaintext = 'darshanprajapatipdeudiv1';
key = [3 2 5 4 1];   

disp("Plaintext = " + plaintext);
disp("Encryption Key = [" + num2str(key) + "]");

cols = length(key);               
rows = ceil(length(plaintext)/cols);

% Step 2: Padding
padLen = rows*cols - length(plaintext);
plaintext_padded = [plaintext repmat('z',1,padLen)];
disp("Plaintext after padding = " + plaintext_padded);

% Step 3: Arrange into matrix (row-wise filling) 
matrix = reshape(plaintext_padded, cols, rows)';  
                
% Step 4: Encryption 
ciphertext = '';
for k = 1:cols
    colIndex = find(key == k);      
    ciphertext = [ciphertext, matrix(:, colIndex)'];
end
disp("Ciphertext = " + ciphertext);

% Step 5: Decryption Key (inverse permutation) 
decryptionKey = zeros(1,cols);
for i = 1:cols
    decryptionKey(key(i)) = i;
end
disp("Decryption Key = [" + num2str(decryptionKey) + "]");

%  Step 6: Decryption 
dec_matrix = char(zeros(rows, cols));   

idx = 1;
for k = 1:cols
    colIndex = find(key == k);
    dec_matrix(:, colIndex) = ciphertext(idx:idx+rows-1)';
    idx = idx + rows;
end

plaintext_received = reshape(dec_matrix',1,[]);
disp("Plaintext Received = " + plaintext_received);
