% 23BIT064, Darshan Prajapati (H2)
% Exp: 2 = Monoalphabetic Cipher

% Monoalphabetic Cipher - Simple Version
text = input('Enter text: ', 's');
key = input('Enter key of 26 unique letters: ', 's');

% Validate key
if length(key)~=26 || length(unique(key))~=26 || ~all(isstrprop(key, 'alpha'))
    error('Key must be 26 unique letters');
end

% Convert to uppercase for processing
upperText = upper(text);
upperKey = upper(key);

% Encryption
encrypted = upperText;
for i = 1:26
    encrypted(upperText=='A'-1+i) = upperKey(i);
    encrypted(text=='a'-1+i) = lower(key(i));
end

% Decryption
decrypted = encrypted;
for i = 1:26
    decrypted(encrypted==upperKey(i)) = 'A'-1+i;
    decrypted(encrypted==lower(key(i))) = 'a'-1+i;
end

disp(['Encrypted: ' encrypted]);
disp(['Decrypted: ' decrypted]);

% OUTPUT
% Enter text: HELLO
% Enter key (26 unique letters): QWERTYUIOPASDFGHJKLZXCVBNM
% Encrypted: ITSSG
% Decrypted: HELLO