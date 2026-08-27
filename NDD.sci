//clear 
//clc 

//NDD table
function f = tableNDD(x, y, n)
    f = zeros(n, n) 
    f(:, 1) = y(:) // first column = y-values  

    for j = 2:n  // starts at column of f[xi, xi+1]
        // element is zero when i < j
        for i = j:n  // starts at row i = j  
            f(i, j) = (f(i, j-1) - f(i-1, j-1)) / (x(i) - x(i-j+1)) 
        end 
    end
endfunction 

// Pn(x) = f[x1] + f[x1,x2]*(x-x1) + f[x1,x2,x3]*(x-x1)*(x-x2) + ...
// poly([m1, m2,..., mn] , "x") -> (x-m1)(x-m2)...(x-mn)
// poly(m, "x", "c") -> m (a constant)
// f(i, j) = f[x1,...,xk] always has i = j
// f[x1,...,xn] * (x-x1)* ... * (x-x_{n-1}) 

// Evaluating new x-value using NDD table 
function [x_new, y_new] = Eval(x, f, n)
    x_new = input("Enter x-value of new point to be evaluated: ")
    y_new = f(1, 1)  // Initialize y_new = f[x1]
    for j = 2:n 
        S = 1

        // for i = (starts at, step, ends at)
        for i = 1:j-1  
            // (x-x_{n-1})*(x-x_{n-2})*...*(x-x1) for i as n-1,n-2,...,1 
            S = S * (x_new - x(j-i))

        end 
        y_new = y_new + ( f(j, j) * S )  // f(j, j) since i = j

    end 
endfunction

// Interpolating Polynomial using NDD table
function P = symbolic(x, f, n)
    P = f(1, 1) 
    for j = 2:n
        S = 1  
        
        for i = 1:j-1 
            S = S * poly(x(j-i), "x")  // (x-x(j-i))*...

        end
        P = P + ( f(j, j) * S )  
    end 
endfunction

function [f, P, y_new] = NDDsolver() 
    [x, y, n] = NDDdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    f = tableNDD(x, y, n)
    P = symbolic(x, f, n)
    mprintf("Your Newton Divided Difference Table is given by\n")
    disp(f)
    mprintf("Interpolated Polynomial: ")
    disp(P)

    [x_new, y_new] = Eval(x, f, n)
    mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            [x_new, y_new] = Eval(x, f, n)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        elseif (str == "2") then
            [x, y, n] = NDDdatapointsInput()
            mprintf("Your datapoints:\nx = ")
            disp(x)
            mprintf("y = ")
            disp(y)

            f = tableNDD(x, y, n)
            P = symbolic(x, f, n)
            mprintf("Your Newton Divided Difference Table is given by\n")
            disp(f)
            mprintf("Interpolated Polynomial: ")
            disp(P)
            [x_new, y_new] = Eval(x, f, n)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        else 
            mprintf("Goodbye!\nType [f, P, y_new] = NDDsolver() to call us again.\n")
            mprintf("NDD table is saved in variable f as a matrix\n")
            mprintf("Interpolated polynomial is saved in variable P\n")  // use horner(P, x-value)
            mprintf("y-value of approximated data point is saved in variable y_new")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//[f, P, y_new] = NDDsolver() 
