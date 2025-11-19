% 23BIT064, Exp6
% Implement a programme for, Hill Cipher

clc; clear; close all;

% Key Matrix
K = [3 3; 2 5];
disp('Key Matrix K:');
disp(K);

% New plaintext input
plaintext = 'MEETMEATNOON';
plaintext = upper(plaintext);
P = double(plaintext) - 65;  % Convert A=0, ..., Z=25

% If length is odd, pad with 'X'
if mod(length(P),2) ~= 0
    P(end+1) = double('X') - 65;
end

% Reshape into 2-letter blocks (rows of 2 columns)
P = reshape(P,2,[])';

% Check determinant conditions
detK = round(det(K));
fprintf('Determinant of Key = %d\n', detK);

if detK == 0
    error('Invalid key: determinant is zero.');
end
if gcd(detK,26) ~= 1
    error('Invalid key: determinant is not coprime with 26.');
else
    fprintf('Determinant is coprime with 26 → Valid Key.\n');
end

% Inverse Key Matrix modulo 26
[g,u,~] = gcd(detK,26);
invDet = mod(u,26);
fprintf('Inverse Determinant : %d\n', invDet);

adjK = adjoint(sym(K));
adjK = double(adjK);
Kinv = mod(invDet * adjK, 26);
disp('Inverse Key Matrix K^-1 mod 26:');
disp(Kinv);

% Encryption
C = mod(P * K, 26);
ciphertext = char(C' + 65);
ciphertext = ciphertext(:)';
fprintf('Ciphertext: %s\n', ciphertext);

% Decryption
P_dec = mod(C * Kinv, 26);
decrypted_text = char(P_dec' + 65);
decrypted_text = decrypted_text(:)';
fprintf('Decrypted Text: %s\n', decrypted_text);
