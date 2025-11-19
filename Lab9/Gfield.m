% 23BIT064
% Experiment 9: Study and Implement a Program for Multiplication of two
% polynomials in Galois field GF(2^8).

clc; clear; close all;

% Define the two polynomials as binary strings
p1 = '10110011';
p2 = '11001010';

% Convert binary strings to numeric vectors
p1 = p1 - '0';
p2 = p2 - '0';

n = length(p1);

% Define the Irreducible Polynomial for GF(2^8) (x^8 + x^4 + x^3 + x + 1)
% This corresponds to '100011011'
G = '100011011' - '0'; 

% Initialize result vector
result = zeros(1, n);

% Precompute powers of p2 (multiplication by x)
q = zeros(n, n);
q(1, :) = p2;
for k = 2:n
    q(k, :) = multiply_by_x(q(k-1, :), G);
end

% Find indices where p1 has a '1' (from right to left)
% fliplr is used for standard polynomial multiplication (lowest power first)
one_idx = find(fliplr(p1) == 1);

% Add (XOR) the corresponding powers of p2
for k = one_idx
    result = xor(result, q(k, :));
end

% Display the final result
fprintf('Result in binary: %s\n', num2str(result, '%d'));

% --- Function Definition ---
% This function multiplies a polynomial A by 'x' in GF(2^8)
function A = multiply_by_x(A, G)
    % Check the Most Significant Bit (MSB)
    msb = A(1);
    
    % Shift left (multiply by x)
    A = [A(2:end), 0];
    
    % If MSB was 1, perform reduction using the irreducible polynomial
    if msb == 1
        % XOR with the generator polynomial (excluding the leading '1' of G)
        A = xor(A, G(2:end));
    end
end
