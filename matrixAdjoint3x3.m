function [result, status] = matrixAdjoint3x3(A)
    result = zeros(3,3);
    status = false;
    
    if isequal(size(A), [3, 3])
        % Manually calculate the cofactor matrix elements
        % Row 1
        c11 = det(A([2 3], [2 3]));
        c12 = -det(A([2 3], [1 3]));
        c13 = det(A([2 3], [1 2]));
        % Row 2
        c21 = -det(A([1 3], [2 3]));
        c22 = det(A([1 3], [1 3]));
        c23 = -det(A([1 3], [1 2]));
        % Row 3
        c31 = det(A([1 2], [2 3]));
        c32 = -det(A([1 2], [1 3]));
        c33 = det(A([1 2], [1 2]));
        
        % The Adjoint is the Transpose of the Cofactor Matrix
        result = [c11 c21 c31; 
                  c12 c22 c32; 
                  c13 c23 c33];
        status = true;
    end
end