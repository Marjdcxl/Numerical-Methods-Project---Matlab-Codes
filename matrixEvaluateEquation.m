function [result, status, msg] = matrixEvaluateEquation(equationStr, A, B)
    result = zeros(3,3);
    status = false;
    msg = '';

    % 1. Check if inputs are valid 3x3 grids
    if ~isequal(size(A), [3, 3]) || ~isequal(size(B), [3, 3])
        msg = 'Both Matrix A and Matrix B must be filled with 3x3 data.';
        return;
    end

    % 2. Clean the input string (remove spaces and convert to lowercase/uppercase handling)
    % We force uppercase 'A' and 'B' so the user can type either 'a' or 'A'
    equationStr = strrep(equationStr, 'a', 'A');
    equationStr = strrep(equationStr, 'b', 'B');

    try
        % The magic step: eval executes the string text as if it were a line of MATLAB code
        % Because variables A and B exist inside this function, eval can read them!
        evalResult = eval(equationStr);
        
        % 3. Verify the final result is a matrix we can display
        if isnumeric(evalResult)
            result = evalResult;
            status = true;
        else
            msg = 'The equation did not return a valid numeric matrix.';
        end
    catch ME
        % If the user types bad math (like 'A ++ B' or variables that don't exist)
        msg = ['Math Error: ', ME.message];
    end
end