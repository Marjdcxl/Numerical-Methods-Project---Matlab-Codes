function [result, status, msg] = matrixPower3x3(A, n)
result = zeros(3,3);
status = false;
msg = '';

% 1. Check if matrix is 3x3
if ~isequal(size(A), [3, 3])
    msg = 'Matrix must be a 3x3 grid.';
    return;
end

% 2. Check if power is a whole number
if mod(n, 1) ~= 0 || n < 0
    msg = 'Power 👎 must be a positive whole number (0, 1, 2, ...).';
    return;
end

% 3. Calculate matrix power
result = A^n; 
status = true;
end