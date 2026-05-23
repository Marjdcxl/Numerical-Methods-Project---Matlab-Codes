function [value, status] = matrixDeterminant3x3(A)
    value = 0;
    status = false;

    if isequal(size(A), [3, 3])
        % MATLAB built-in function for determinant
        value = det(A);
        status = true;
    else
        status = false;
    end
end