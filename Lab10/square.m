% 23BIT064
% Experiment 10: Study and Implement a Program for Fast Exponentiation
% Algorithm Using Square and Multiply Method.

clc; clear; close all;

base = 3; base_0 = base;
exponent = 31;exponent_0 = exponent;
result = 1;

while exponent > 0
    if mod(exponent,2) == 0
        base = base * base;
        exponent = exponent/2;
    else
        result = result * base;
        exponent = exponent - 1;
    end
end

disp(['Result of ', num2str(base_0), '^', num2str(exponent_0), ' = ', num2str(result)]);
