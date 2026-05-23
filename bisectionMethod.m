function [root, data] = bisectionMethod(f, xl, xu, es)
    iter = 0;
    ea = 100; 
    xr = xl;  
    data = {}; % Changed to cell array
    
    while ea > es
        iter = iter + 1;
        xrold = xr;
        xr = (xl + xu) / 2; 
        f_xl = f(xl);
        f_xr = f(xr);
        
        prod_f = f_xl * f_xr;
        
        % Calculate approximate error (Bisection uses % in PDF)
        if iter > 1
            ea = abs((xr - xrold) / xr) * 100;
            ea_str = ea; % Store as number for UI
        else
            ea_str = ''; % Leave blank for first iteration
        end
        
        % Determine sub-interval remark based on PDF
        if prod_f < 0
            remark = '1st subinterval';
        elseif prod_f > 0
            remark = '2nd subinterval';
        else
            remark = 'Exact root';
        end
        
        % Format: [Iter, xl, xr, xu, f(xl), f(xr), ea(%), f(xl)*f(xr), Remark]
        data = [data; {iter, xl, xr, xu, f_xl, f_xr, ea_str, prod_f, remark}];
        
        if prod_f < 0
            xu = xr; 
        elseif prod_f > 0
            xl = xr; 
        else
            ea = 0; 
        end
        
        if iter > 100, break; end 
    end
    root = xr;
end