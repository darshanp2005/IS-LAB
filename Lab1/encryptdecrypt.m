% 23BIT064, Darshan Prajapati
% Caeser Cipher, Perform the Shifting operation (Key can take any) for encryption and decryption
clc; clear;

% Input key and string
key = input('Please give a key to shift: ');
a = input('Enter your string: ', 's');
b = char(a);

% Preallocate for speed, creates a char array of n space characters
encrypt = blanks(length(b));

% Encryption
for i = 1:length(b)
    val1 = double(b(i));
    if val1 >= 65 && val1 <= 90  % Uppercase letters
        shift1 = mod(val1 - 65 + key, 26) + 65;
        encrypt(i) = char(shift1);
    elseif val1 >= 97 && val1 <= 122  % Lowercase letters
        shift1 = mod(val1 - 97 + key, 26) + 97;
        encrypt(i) = char(shift1);
    else
        encrypt(i) = b(i);  % Non-alphabetic characters remain unchanged
    end
end

disp(['Encrypted string: ', encrypt]);

% Preallocate for decryption
decrypt = blanks(length(encrypt));

% Decryption
for i = 1:length(encrypt)
    val2 = double(encrypt(i));
    if val2 >= 65 && val2 <= 90
        shift2 = mod(val2 - 65 - key, 26);
        if shift2 < 0
            shift2 = shift2 + 26;
        end
        shift2 = shift2 + 65;
        decrypt(i) = char(shift2);
    elseif val2 >= 97 && val2 <= 122
        shift2 = mod(val2 - 97 - key, 26);
        if shift2 < 0
            shift2 = shift2 + 26;
        end
        shift2 = shift2 + 97;
        decrypt(i) = char(shift2);
    else
        decrypt(i) = encrypt(i);
    end
end

disp(['Decrypted string: ', decrypt]);