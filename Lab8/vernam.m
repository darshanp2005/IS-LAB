% % 23BIT064, Exp8.
% % Implement a programme for Vernam and Vignere.
% % bitxor(3,5), for xor use xor(a,b)., 
% % for dectobin, x = dec2bin(n,3) than x= '011', also bin2dec(z).
% 
% clc; clear; close all;
% 
% % Define plaintext and key.
% plaintext = 'hello';
% key = 'dar';
% 
% plainD = double(plaintext);
% k = double(key);
% 
% keyE = repmat(k, 1, ceil(length(plainD)/length(k)));
% keyE = keyE(1:length(plainD));
% 
% % Encryption using XOR operation.
% ciph = bitxor(plainD, keyE);
% disp('Cipher text numeric:');
% disp(ciph);
% 
% % Convert cipher numeric values back to characters.
% ciphR = mod(ciph,26) + double('a');
% cipht = char(ciphR);
% disp('Cipher text:');
% disp(cipht);
% 
% % Decryption code.
% decrypt = bitxor(ciph, keyE);
% decryptTex = char(decrypt);
% 
% disp('Decrypted text: ');
% disp(decryptTex);


%% Vernam Cipher
clc; clearvars; close all;
plaintext = 'HELLO';
key = 'DAR';

% Repeat the key & make length equal to plaintext
n = ceil(length(plaintext)/length(key));
repeatedKey = repmat(key,1,n);
repeatedKey = repeatedKey(1:length(plaintext));

% Encryption
pt_num = double(plaintext);
key_num = double(repeatedKey);
cipher = bitxor(pt_num, key_num);
cipher1 = mod(cipher,26) + double('A');
ciphertext = char(cipher1);

% Decryption
decipher = bitxor(cipher, key_num);
decryptedtext = char(decipher);

disp('Vernam Cipher Results:');
disp(['Plaintext : ' plaintext]);
disp(['Key : ' repeatedKey]);
disp(['Ciphertext : ' ciphertext]);
disp(['Decryptedtext : ' decryptedtext]);
