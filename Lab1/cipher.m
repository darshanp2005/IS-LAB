% 23BIT064, Darshan Prajapati
% Perform the Shifting operation (Key can take any) for encryption
% For Encryption of a Cypher Text
clc; clear;
key = input('Please give a key to shift:');
a = input('Enter your tring:','s');
b = char(a);     

%Encryption
encrypt = '';    

for i = 1:length(b)
    ch = b(i);
    val = single(ch);  
    if val >= 65 && val <= 90
        shift = mod(val - 65 + key, 26);  
        encrypt(end+1) = char(shift + 65);
    elseif val >= 97 && val <= 122
        shift = mod(val - 97 + key, 26);  
        encrypt(end+1) = char(shift + 97);
    elseif val == 32
        encrypt(end+1) = ' ';  
    end
end

disp('Encrypted string: ');
disp(encrypt);

% DECRYPTION
% disp('Your Encrypted string: ');
% disp(encrypt);
% decrypt = '';   
% for j = 1:length(encrypt)
%     ch1 = encrypt(j);
%     val1 = single(ch1); 
%     if val1 >= 65 && val1 <= 90
%         shift1 = mod(val1 - 65 - key, 26);  
%         decrypt(end+1) = char(shift1 + 65);
%     elseif val1 >= 97 && val1 <= 122
%         shift1 = mod(val1 - 97 - key, 26);  
%         decrypt(end+1) = char(shift1 + 97);
%     elseif val1 == 32
%         decrypt(end+1) = ' '; 
%     end
% end
% 
% disp('Your Decrypted string: ');
% disp(decrypt);