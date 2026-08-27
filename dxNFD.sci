clear 
clc 

function [dy_dx, d2y_dx2, d3y_dx3] = dxNFDsolver()
    [x, y, n, h] = forbackdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    f = tableNFD(x, y, n)
    P = forsymbolic(x, f, n)
    mprintf("Interpolated Polynomial: ")
    disp(P)
    [x_new, y_new, s] = EvalF(x, f, n, h)

    // 1st Derivative
    dy_ds = 0  // initialize sum of polynomial derivative as zero 
    prodfactorial = 1  // initialize 0! = 1
    for k = 1:n-1  
        // k! = k * (k-1)! where k-1 is variable prodfactorial 
        // when k = 1 -> 1! = 1*1 
        // when k = 2 -> 2! = 2*1 
        // when k = 3 -> 3! = 3*2! 
        // when k = 4 -> 4! = 4*3! 
        // when k = 5 -> 5! = 5*4! 
        prodfactorial = k * prodfactorial 

        ds_term = 0 
        for j = 1:k 
            subterm = 1
            for i = 1:k 
                // omits a factor when i = j
                if (i ~= j) then  // always skips the first loop since i = j = 1
                    // starts at i-1 = 0 up to k-1  
                    subterm = subterm * (s - (i-1))
                end 
            end 
            ds_term = ds_term + subterm  // sum of a term in dy_ds
        end 
        // the 1st derivative polynomial starts at \Delta f(x1) so f(2, 2)
        dy_ds = dy_ds + ((f(k+1, k+1) * ds_term) / prodfactorial)
    end 
    dy_dx = dy_ds / h

    // 1st Derivative Polynomial
    P_ds = 0  // initialize sum of polynomial derivative as zero 
    prodfactorial = 1  // initialize 0! = 1
    for k = 1:n-1  
        prodfactorial = k * prodfactorial 

        ds_term = 0 
        for j = 1:k 
            subterm = 1
            for i = 1:k 
                // omits a factor when i = j
                if (i ~= j) then  // always skips the first loop since i = j = 1
                    // starts at i-1 = 0 up to k-1  
                    subterm = subterm * poly(i-1, "s")
                end 
            end 
            ds_term = ds_term + subterm  // sum of a term in dy_ds
        end 
        // the 1st derivative polynomial starts at \Delta f(x1) so f(2, 2)
        P_ds = P_ds + ((f(k+1, k+1) * ds_term) / prodfactorial)
    end 
    P_dx = P_ds / h

    // 2nd Derivative
    d2y_ds2 = f(3, 3)  // initialize sum of polynomial derivative as \Delta^2 f(x1) 
    prodfactorial = 2  
    for k = 3:n-1    
        // k! = k * (k-1)! where k-1 is variable prodfactorial 
        // when k = 3 -> 3! = 3*2 initial computation 
        // when k = 4 -> 4! = 4*3! 
        // when k = 5 -> 5! = 5*4! 
        prodfactorial = k * prodfactorial 

        ds2_term = 0 
        for j = 1:k 
            for i = 1:k 
                if (i ~= j) then
                    subterm = 1
                    for l = 1:k 
                        if (l ~= i & l ~= j) then 
                            // minuend = l-1 = 0, 1, 2 in first index 
                            subterm = subterm * (s - (l-1))
                        end
                    end 
                    ds2_term = ds2_term + subterm  // sum of a term in dy_ds

                end 
            end 
        end 
        d2y_ds2 = d2y_ds2 + ((f(k+1, k+1) * ds2_term) / prodfactorial)
    end 
    d2y_dx2 = d2y_ds2 / h^2

    // 2nd Derivative Polynomial
    P_ds2 = f(3, 3)  // initialize sum of polynomial derivative as \Delta^2 f(x1) 
    prodfactorial = 2  
    for k = 3:n-1    
        // k! = k * (k-1)! where k-1 is variable prodfactorial 
        // when k = 3 -> 3! = 3*2 initial computation 
        // when k = 4 -> 4! = 4*3! 
        // when k = 5 -> 5! = 5*4! 
        prodfactorial = k * prodfactorial 

        ds2_term = 0 
        for j = 1:k 
            for i = 1:k 
                if (i ~= j) then
                    subterm = 1
                    for l = 1:k 
                        if (l ~= i & l ~= j) then 
                            // minuend = l-1 = 0, 1, 2 in first index 
                            subterm = subterm * poly(l-1, "s")
                        end
                    end 
                    ds2_term = ds2_term + subterm  // sum of a term in dy_ds

                end 
            end 
        end 
        P_ds2 = P_ds2 + ((f(k+1, k+1) * ds2_term) / prodfactorial)
    end 
    P_dx2 = P_ds2 / h^2

    // 3rd Derivative
    d3y_ds3 = f(4, 4)  // initialize sum of polynomial derivative as \Delta^3 f(x1) 
    prodfactorial = 6  
    for k = 4:n-1    
        // k! = k * (k-1)! where k-1 is variable prodfactorial  
        // when k = 4 -> 4! = 4*6 = 4*3! initial computation 
        // when k = 5 -> 5! = 5*4! 
        prodfactorial = k * prodfactorial 

        ds3_term = 0 
        for j = 1:k 
            for i = 1:k 
                if (i ~= j) then
                    for l = 1:k 
                        if (l ~= i & l ~= j) then 
                            subterm = 1
                            for m = 1:k 
                                if (m ~= i & m ~= j & m ~= l) then
                                    subterm = subterm * (s - (m-1))
                                end 
                            end
                            ds3_term = ds3_term + subterm 
                            
                        end 
                    end  
                end 
            end 
        end 
        d3y_ds3 = d3y_ds3 + ((f(k+1, k+1) * ds3_term) / prodfactorial)
    end 
    d3y_dx3 = d3y_ds3 / h^3

    // 3rd Derivative Polynomial
    P_ds3 = f(4, 4)  // initialize sum of polynomial derivative as \Delta^3 f(x1) 
    prodfactorial = 6  
    for k = 4:n-1    
        // k! = k * (k-1)! where k-1 is variable prodfactorial  
        // when k = 4 -> 4! = 4*6 = 4*3! initial computation 
        // when k = 5 -> 5! = 5*4! 
        prodfactorial = k * prodfactorial 

        ds3_term = 0 
        for j = 1:k 
            for i = 1:k 
                if (i ~= j) then
                    for l = 1:k 
                        if (l ~= i & l ~= j) then 
                            subterm = 1
                            for m = 1:k 
                                if (m ~= i & m ~= j & m ~= l) then
                                    subterm = subterm * poly(m-1, "s")
                                end 
                            end
                            ds3_term = ds3_term + subterm 
                            
                        end 
                    end  
                end 
            end 
        end 
        P_ds3 = P_ds3 + ((f(k+1, k+1) * ds3_term) / prodfactorial)
    end 
    P_dx3 = P_ds3 / h^3

    mprintf("1st Derivative: %.6f", dy_dx)
    mprintf("1st Derivative Polynomial: %.6f", P_dx)
    mprintf("2nd Derivative: %.6f", d2y_dx2)
    mprintf("2nd Derivative Polynomial: %.6f", P_dx2)
    mprintf("3rd Derivative: %.6f", d3y_dx3)
    mprintf("3rd Derivative Polynomial: %.6f", P_dx3)
endfunction
