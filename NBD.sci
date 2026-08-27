//clear 
//clc 

function f = tableNBD(x, y, n)
    f = zeros(n, n) 
    f(:, 1) = y(:) // first column = y-values  

    m = n-1
    j = 2
    while (j <= n)
        for i = m:-1:1
            f(i, j) = (f(i+1, j-1) - f(i, j-1))  // No denominator  

        end 
        j = j + 1
        m = m - 1

    end 
endfunction 

function [x_new, y_new, s] = EvalB(x, f, n, h)
    x_new = input("Enter x-value of new point to be evaluated: ")
    // s = (x - xn)/h 
    s = (x_new - x(n))/h
    // f(xn) + \nabla f(xn) * s 
    y_new = f(n, 1) + (f(n-1, 2) * s) 
    // for-loop starts at \nabla^2 f(xn)
    m = n-2
    j = 3
    while (j <= n) 
        Sum = s

        prodfactorial = j-1  // starts at 2
        fixednumber = prodfactorial 
        // factorial starts at 2!  
        for r = 1:fixednumber-1  
            prodfactorial = prodfactorial * (fixednumber - r)

        end 

        for r = 2:j-1
            minuend = j-r
            Sum = Sum * (s + minuend)

        end 
        // we must start at \nabla^2 f(xn) with i=n-2 and j=3
        // f(row) starts at m = n-2 
        // then m = n-2-1 = n-3 
        y_new = y_new + ((f(m, j) * Sum) / prodfactorial)
        j = j + 1
        m = m - 1

    end 
endfunction 

function P = backsymbolic(x, f, n, h)
    // s = (x - xn)/h 
    P = f(n, 1) + (f(n-1, 2) * poly(0, "s")) 
    // for-loop starts at \nabla^2 f(xn)
    m = n-2
    j = 3
    while (j <= n) 
        Sum = poly(0, "s")

        prodfactorial = j-1  // starts at 2
        fixednumber = prodfactorial 
        // factorial starts at 2!  
        for r = 1:fixednumber-1  
            prodfactorial = prodfactorial * (fixednumber - r)

        end 

        for r = 2:j-1
            // poly(minuend, "s") -> (s - minuend), but we must have (s + minuend)
            // so multiply minuend by -1 
            minuend = -1*(j-r)
            Sum = Sum * poly(minuend, "s")

        end 
        P = P + ((f(m, j) * Sum) / prodfactorial)
        j = j + 1
        m = m - 1

    end 
endfunction 

function [f, P, y_new, s] = NBDsolver()
    [x, y, n, h] = forbackdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    f = tableNBD(x, y, n)
    P = backsymbolic(x, f, n)
    mprintf("Your Newton Backward Difference Table is given by\n")
    disp(f)

    [x_new, y_new, s] = EvalB(x, f, n, h)
    mprintf("Interpolated Polynomial: ")
    disp(P)
    mprintf("h = %.4f\n", h)
    mprintf("s = %.4f\n", s)
    mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

    mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            [x_new, y_new] = EvalB(x, f, n, h)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        elseif (str == "2") then
            [x, y, n, h] = forbackdatapointsInput()
            mprintf("Your datapoints:\nx = ")
            disp(x)
            mprintf("y = ")
            disp(y)

            f = tableNBD(x, y, n)
            P = forsymbolic(x, f, n)
            mprintf("Your Newton Forward Difference Table is given by\n")
            disp(f)

            [x_new, y_new, s] = EvalB(x, f, n, h)
            mprintf("Interpolated Polynomial: ")
            disp(P)
            mprintf("h = %.4f\n", h)
            mprintf("s = %.4f\n", s)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        else 
            mprintf("Goodbye!\nType [f, P, y_new, s] = NBDsolver() to call us again.\n")
            mprintf("NBD table is saved in variable f as a matrix\n")
            mprintf("Interpolated polynomial is saved in variable P\n")  // use horner(P, s-value)
            mprintf("s-value for interpolated polynomial P is saved in variable s\n")
            mprintf("y-value of approximated data point is saved in variable y_new")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//[f, P, y_new, s] = NBDsolver()
