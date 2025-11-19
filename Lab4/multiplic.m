% 23BIT064, Exp4 (i) Multiplicative code
% Implement a programme for Multiplicative Cipher
clc; clear; close all;

% Input the key for encryption
mulKey = input('Enter the key (must be coprime with 26): ');

% Encryption
if gcd(mulKey, 26) == 1
    plaintext = input('Enter the String: ', 's');
    plaintext = upper(plaintext);
    ciphertext = ''; % Initialize the ciphertext
    for i = 1:length(plaintext)
        if isletter(plaintext(i))
            % Apply the multiplicative cipher formula
            a = mod((mulKey * (double(plaintext(i)) - double('A'))), 26);
            ciphertext(i) = char(a + double('A'));
        else
            ciphertext(i) = plaintext(i); 
        end
    end
    disp(['Ciphertext: ', ciphertext]);
else
    disp('The key is not valid for the multiplicative cipher.');
    return; % Exit if the key is invalid
end

% Decryption
% Helper function to find modular inverse 
function inv = modInverse(a, m)
    [g, x, ~] = gcdExtended(a, m);
    if g ~= 1
        error('Modular inverse does not exist.');
    else
        inv = mod(x, m);
    end
end

% Extended Euclidean Algorithm 
function [g, x, y] = gcdExtended(a, b)
    if b == 0
        g = a;
        x = 1;
        y = 0;
    else
        [g, x1, y1] = gcdExtended(b, mod(a, b));
        x = y1;
        y = x1 - floor(a / b) * y1;
    end
end

% Calculate modular inverse of the key
mulInv = modInverse(mulKey, 26); 

decryptedText = ''; % Initialize decrypted text

for i = 1:length(ciphertext)
    if isletter(ciphertext(i))
        % Apply multiplicative inverse formula for decryption
        a = mod(mulInv * (double(ciphertext(i)) - double('A')), 26);
        decryptedText(i) = char(a + double('A'));
    else
        decryptedText(i) = ciphertext(i);
    end
end

disp(['Decrypted Text: ', decryptedText]);