function [root, data] = incrementalMethod(f, xl, dx, es)
    % f: function handle
    % xl: initial lower guess
    % dx: initial increment
    % es: stopping criterion (error tolerance)
    iter = 0;
    ea = 100; 
    data = {}; % Changed from [] to {} to support text strings in the Remark column
    
    while ea > es
        iter = iter + 1;
        xu = xl + dx;
        f_xl = f(xl);
        f_xu = f(xu);
        
        % Column 7: Calculate the sign change product
        prod_f = f_xl * f_xu; 
        
        % Column 8: Determine the action taken based on the sign change
        if prod_f < 0
            remark = 'Sign Change (Shrink dx)';
            
            % Save all 8 columns to the cell array row
            data = [data; {iter, xl, dx, xu, f_xl, f_xu, prod_f, remark}]; %#ok<AGROW>
            
            % Revert and shrink dx
            dx = dx / 10; 
        else
            remark = 'No Sign Change';
            
            % Save all 8 columns to the cell array row
            data = [data; {iter, xl, dx, xu, f_xl, f_xu, prod_f, remark}]; %#ok<AGROW>
            
            % Move to next interval
            xl = xu;
        end
        
        ea = abs(dx); % Current step size acts as the error
        
        if iter > 200, break; end % Safety break
    end
    root = xl;
end