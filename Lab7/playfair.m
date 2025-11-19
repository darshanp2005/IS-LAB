% 23BIT064, Exp7
% Implement a programme for, Playfair Matrix
clc; clear; close all;

ptext = 'HIJACK';
key = 'SYSTEM'; 
dummy1 = 'X'; % Also called filter letter
dummy2 = 'Y'; 

fprintf('Playfair Cipher Execution\n');
fprintf('Plaintext: %s\n', ptext);
fprintf('Key: %s\n\n', key); 

ptext = upper(strrep(ptext, ' ', ''));
key = upper(strrep(key, ' ', ''));
ptext = strrep(ptext, 'J', 'I');
processedKey = unique(strrep(key, 'J', 'I'), 'stable');

%Generate the 5x5 Key Matrix
baseAlphabet = 'ABCDEFGHIKLMNOPQRSTUVWXYZ';
matrixString = [processedKey, setdiff(baseAlphabet, processedKey)];
playfairGrid = reshape(matrixString, 5, 5)';

fprintf('Generated 5x5 Key Matrix:\n');
disp(playfairGrid);

%Plaintext into Digraphs
i = 1;
proce_text = '';
while i < length(ptext)
    char1 = ptext(i);
    char2 = ptext(i+1);
    if char1 == char2
        proce_text = [proce_text, char1, dummy1];
        i = i + 1;
    else
        proce_text = [proce_text, char1, char2];
        i = i + 2;
    end
end

if i == length(ptext)
    proce_text = [proce_text, ptext(end)];
end

if mod(length(proce_text), 2) ~= 0
    proce_text = [proce_text, dummy2];
end

digraphs = reshape(proce_text, 2, [])';

%Encryption Process
ciphertext = '';
for i = 1:size(digraphs, 1)
    pair = digraphs(i, :);
    [r1, c1] = find(playfairGrid == pair(1));
    [r2, c2] = find(playfairGrid == pair(2));

    if r1 == r2 
        ciphertext = [ciphertext, playfairGrid(r1, mod(c1, 5) + 1), playfairGrid(r2, mod(c2, 5) + 1)];
    elseif c1 == c2 
        ciphertext = [ciphertext, playfairGrid(mod(r1, 5) + 1, c1), playfairGrid(mod(r2, 5) + 1, c2)];
    else % Rectangle
        ciphertext = [ciphertext, playfairGrid(r1, c2), playfairGrid(r2, c1)];
    end
end

% Decryption Process
encrypted_digraphs = reshape(ciphertext, 2, [])';
decrypted_text = '';
for i = 1:size(encrypted_digraphs, 1)
    pair = encrypted_digraphs(i, :);
    [r1, c1] = find(playfairGrid == pair(1));
    [r2, c2] = find(playfairGrid == pair(2));

    if r1 == r2 % Same row
        decrypted_text = [decrypted_text, playfairGrid(r1, mod(c1 - 2, 5) + 1), playfairGrid(r2, mod(c2 - 2, 5) + 1)];
    elseif c1 == c2 % Same column
        decrypted_text = [decrypted_text, playfairGrid(mod(r1 - 2, 5) + 1, c1), playfairGrid(mod(r2 - 2, 5) + 1, c2)];
    else % Rectangle
        decrypted_text = [decrypted_text, playfairGrid(r1, c2), playfairGrid(r2, c1)];
    end
end

fprintf('\nResults\n');
fprintf('Encrypted Ciphertext: %s\n', ciphertext);
fprintf('Decrypted Text: %s\n', decrypted_text);