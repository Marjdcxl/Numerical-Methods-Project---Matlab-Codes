function [result, status] = matrixMultiplication3x3(A, B)
% Initialize outputs
result = zeros(3,3);
status = false;

% Check if both inputs are 3x3
[rA, cA] = size(A);
[rB, cB] = size(B);

if rA == 3 && cA == 3 && rB == 3 && cB == 3
    % Standard Matrix Multiplication (Dot Product)
    result = A * B; 
    status = true;
else
    status = false;
end
end