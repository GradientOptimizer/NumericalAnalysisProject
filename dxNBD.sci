clear 
clc 

function [dy_dx, d2y_dx2, d3y_dx3] = dxNBDsolver()
    [x, y, n, h] = forbackdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    f = tableNBD(x, y, n)
    P = backsymbolic(x, f, n)
    mprintf("Interpolated Polynomial: ")
    disp(P)
    [x_new, y_new, s] = EvalF(x, f, n, h)

    // 1st Derivative
    dy_ds = 0
    prodfactorial = 1
    for k = 1:n-1
        prodfactorial = k * prodfactorial

        ds_term = 0
        for j = 1:k
            subterm = 1
            for i = 1:k
                if (i ~= j) then
                    subterm = subterm * (s + (i-1))
                end
            end
            ds_term = ds_term + subterm
        end
        // f(n-k, k+1) mirrors EvalB: m=n-2,j=3 -> f(n-2,3) for k=2
        dy_ds = dy_ds + ((f(n-k, k+1) * ds_term) / prodfactorial)
    end
    dy_dx = dy_ds / h

    // 1st Derivative Polynomial
    P_ds = 0
    prodfactorial = 1
    for k = 1:n-1
        prodfactorial = k * prodfactorial

        ds_term = 0
        for j = 1:k
            subterm = 1
            for i = 1:k
                if (i ~= j) then
                    subterm = subterm * poly(-(i-1), "s")
                end
            end
            ds_term = ds_term + subterm
        end
        P_ds = P_ds + ((f(n-k, k+1) * ds_term) / prodfactorial)
    end
    P_dx = P_ds / h

    // 2nd Derivative
    d2y_ds2 = f(n-2, 3)
    prodfactorial = 2
    for k = 3:n-1
        prodfactorial = k * prodfactorial

        ds2_term = 0
        for j = 1:k
            for i = 1:k
                if (i ~= j) then
                    subterm = 1
                    for l = 1:k
                        if (l ~= i & l ~= j) then
                            subterm = subterm * (s + (l-1))
                        end
                    end
                    ds2_term = ds2_term + subterm
                end
            end
        end
        d2y_ds2 = d2y_ds2 + ((f(n-k, k+1) * ds2_term) / prodfactorial)
    end
    d2y_dx2 = d2y_ds2 / h^2

    // 2nd Derivative Polynomial
    P_ds2 = f(n-2, 3)
    prodfactorial = 2
    for k = 3:n-1
        prodfactorial = k * prodfactorial

        ds2_term = 0
        for j = 1:k
            for i = 1:k
                if (i ~= j) then
                    subterm = 1
                    for l = 1:k
                        if (l ~= i & l ~= j) then
                            subterm = subterm * poly(-(l-1), "s")
                        end
                    end
                    ds2_term = ds2_term + subterm
                end
            end
        end
        P_ds2 = P_ds2 + ((f(n-k, k+1) * ds2_term) / prodfactorial)
    end
    P_dx2 = P_ds2 / h^2

    // 3rd Derivative
    d3y_ds3 = f(n-3, 4)
    prodfactorial = 6
    for k = 4:n-1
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
                                    subterm = subterm * (s + (m-1))
                                end
                            end
                            ds3_term = ds3_term + subterm
                        end
                    end
                end
            end
        end
        d3y_ds3 = d3y_ds3 + ((f(n-k, k+1) * ds3_term) / prodfactorial)
    end
    d3y_dx3 = d3y_ds3 / h^3

    // 3rd Derivative Polynomial
    P_ds3 = f(n-3, 4)
    prodfactorial = 6
    for k = 4:n-1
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
                                    subterm = subterm * poly(-(m-1), "s")
                                end
                            end
                            ds3_term = ds3_term + subterm
                        end
                    end
                end
            end
        end
        P_ds3 = P_ds3 + ((f(n-k, k+1) * ds3_term) / prodfactorial)
    end
    P_dx3 = P_ds3 / h^3

    mprintf("1st Derivative: %.6f\n", dy_dx)
    mprintf("1st Derivative Polynomial: ")
    disp(P_dx)
    mprintf("2nd Derivative: %.6f\n", d2y_dx2)
    mprintf("2nd Derivative Polynomial: ")
    disp(P_dx2)
    mprintf("3rd Derivative: %.6f\n", d3y_dx3)
    mprintf("3rd Derivative Polynomial: ")
    disp(P_dx3)
endfunction
