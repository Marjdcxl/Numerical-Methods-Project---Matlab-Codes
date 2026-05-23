function [root, data] = newtonRaphsonMethod(f, df, xi, es)
    iter = 0;
    ea = 100;
    data = {}; % Changed to cell array
    
    % Store Iteration 0 (Initial Guess)
    f_xi = f(xi);
    df_xi = df(xi);
    data = [data; {iter, xi, '', f_xi, df_xi}];
    
    while ea > es
        iter = iter + 1;
        xrold = xi;
        
        f_xi = f(xi);
        df_xi = df(xi);
        
        % Newton-Raphson Formula
        xi = xi - (f_xi / df_xi);
        
        % Calculate error (PDF does NOT multiply by 100)
        if xi ~= 0
            ea_val = abs((xi - xrold) / xi);
        else
            ea_val = 0;
        end
        
        ea = ea_val; % Update loop condition
        
        % Get updated function evaluations for the new root
        f_xi_new = f(xi);
        df_xi_new = df(xi);
        
        % Format: [Iter, xi, ea, f(xi), f'(xi)]
        data = [data; {iter, xi, ea_val, f_xi_new, df_xi_new}];
        
        if iter > 100, break; end
    end
    root = xi;
end