function [result, status] = matrixTranspose3x3(A)
result = zeros(3,3);
status = false;

if isequal(size(A), [3, 3])
    % The ' operator flips the rows and columns
    result = A'; 
    status = true;
else
    status = false;
end
end