% 23BIT064, Exp3(ii) Compute Multiplicative Inverse using Extended Euclidean Algorithm

function invVal = extendedeucli(num, modN)
    % Keep inputs within range
    num = mod(num, modN);

    % Run extended GCD
    [d, u, v] = egcd(num, modN);

    % If gcd ≠ 1, no inverse exists
    if d ~= 1
        invVal = NaN;
    else
        % Make sure inverse is positive
        invVal = mod(u, modN);
    end
end

function [d, u, v] = egcd(p, q)
    if q == 0
        d = p;
        u = 1;
        v = 0;
    else
        [d, u1, v1] = egcd(q, mod(p, q));
        u = v1;
        v = u1 - floor(p/q) * v1;
    end
end
