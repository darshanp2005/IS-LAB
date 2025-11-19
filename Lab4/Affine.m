% 23BIT064, Exp4 (ii) Affine Cipher code
% Implement a programme for Affine cipher

clc; clear; close all;

% Input Keys 
multKey = input('Enter multiplicative key (must be coprime with 26): ');
addKey  = input('Enter additive key: ');

alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
n = length(alphabet);
plainText = input('Enter the plaintext: ', 's');
cipherText = '';   

% Encryption Process
for i = 1:length(plainText)
    idx = find(alphabet == upper(plainText(i)));
    
    if ~isempty(idx)   
        encIdx = mod(multKey * (idx-1) + addKey, n) + 1; 
        cipherText = [cipherText alphabet(encIdx)];
    else
        cipherText = [cipherText plainText(i)]; 
    end
end

disp(['Ciphertext: ', cipherText]);

% --- Compute Modular Inverse for Decryption ---
% multiplicative inverse of multKey mod n
multInv = -1;
for k = 1:n
    if mod(multKey * k, n) == 1
        multInv = k;
        break;
    end
end

if multInv == -1
    error('No modular inverse exists! Choose a different multiplicative key.');
end

%Decryption Process
decryptedText = '';
for i = 1:length(cipherText)
    idx = find(alphabet == upper(cipherText(i)));
    
    if ~isempty(idx)
        decIdx = mod(multInv * ((idx-1) - addKey), n) + 1;
        decryptedText = [decryptedText alphabet(decIdx)];
    else
        decryptedText = [decryptedText cipherText(i)];
    end
end

disp(['Decrypted Text: ', decryptedText]);
                 