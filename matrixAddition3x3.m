function [result, status] = matrixAddition3x3(A, B)
    % Initialize outputs
    result = zeros(3,3);
    status = false;

    % Check if both matrices are 3x3
    [rA, cA] = size(A);
    [rB, cB] = size(B);

    if rA == 3 && cA == 3 && rB == 3 && cB == 3
        result = A + B; % Perform addition[cite: 1]
        status = true;  % Success[cite: 1]
    else
        status = false; % Failure[cite: 1]
    end
end