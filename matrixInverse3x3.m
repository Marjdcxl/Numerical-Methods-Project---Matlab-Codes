function [result, status, msg] = matrixInverse3x3(A)
result = zeros(3,3);
status = false;
msg = '';

if isequal(size(A), [3, 3])
    d = det(A); % Check the determinant first

    if abs(d) < 1e-10
        status = false;
        msg = 'Matrix is singular (Determinant is 0) and cannot be inverted.';
    else
        result = inv(A); % Standard MATLAB inverse function
        status = true;
    end
else
    status = false;
    msg = 'Please ensure the matrix is 3x3.';
end
end