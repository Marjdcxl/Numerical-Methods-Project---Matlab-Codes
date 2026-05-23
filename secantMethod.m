function [root, tableData] = secantMethod(f, xi_minus_1, xi, es)
    maxIter = 100;
    tableData = {}; % Changed to cell array
    ea = 100; 
    
    for i = 1:maxIter
        f_xi = f(xi);
        f_xi_minus_1 = f(xi_minus_1);
        
        % Secant Formula
        xi_plus_1 = xi - (f_xi * (xi - xi_minus_1)) / (f_xi - f_xi_minus_1);
        
        % Calculate approximate error (PDF does NOT multiply by 100)
        if i > 1
            ea = abs((xi_plus_1 - xi) / xi_plus_1);
            ea_str = ea;
        else
            ea_str = ''; % Blank for the first iteration
        end
        
        % Store data: [Iter, xi-1, xi, xi+1, ea, f(xi-1), f(xi), f(xi+1)]
        tableData = [tableData; {i, xi_minus_1, xi, xi_plus_1, ea_str, f_xi_minus_1, f_xi, f(xi_plus_1)}];
        
        % Check stopping criterion
        if i > 1 && ea < es
            break;
        end
        
        % Update guesses for next iteration
        xi_minus_1 = xi;
        xi = xi_plus_1;
    end
    root = xi_plus_1;
end
