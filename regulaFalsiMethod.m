function [root, data] = regulaFalsiMethod(f, xl, xu, es)
    iter = 0;
    ea = 100;
    xr = xl;
    data = {}; % Changed to cell array
    
    while ea > es
        iter = iter + 1;
        xrold = xr;
        f_xl = f(xl);
        f_xu = f(xu);
        
        xr = (xu*f_xl - xl*f_xu) / (f_xl - f_xu);
        f_xr = f(xr);
        prod_f = f_xl * f_xr;
        
        % Calculate error (Regula-Falsi PDF does NOT multiply by 100)
        if iter > 1
            ea = abs((xr - xrold) / xr);
            ea_str = ea;
        else
            ea_str = '';
        end
        
        % Format the remark column mimicking the PDF's last column
        if prod_f < 0
            remark = '< 0, x_R = x_U';
        elseif prod_f > 0
            remark = '> 0, x_R = x_L';
        else
            remark = '= 0, Exact Root';
        end
        
        % Format: [Iter, xl, xu, xr, ea, f(xl), f(xu), f(xr), f(xl)*f(xr) Condition]
        data = [data; {iter, xl, xu, xr, ea_str, f_xl, f_xu, f_xr, remark}];
        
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