% 23BIT064, Darshan P, Exp3
% i) Implement Euclidian Method to compute GCD.

function result = euclidian(x, y)
    x = abs(x);
    y = abs(y);

    % Handle trivial cases
    if x == 0
        result = y;
        return;
    elseif y == 0
        result = x;
        return;
    end

    % Euclidean algorithm
    while y ~= 0
        temp = mod(x, y);
        x = y;
        y = temp;
    end

    result = x;
end
