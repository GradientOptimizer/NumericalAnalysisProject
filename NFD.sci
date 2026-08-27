//clear 
//clc 

function f = tableNFD(x, y, n)
    f = zeros(n, n) 
    f(:, 1) = y(:) // first column = y-values  

    for j = 2:n  
        // element is zero when i < j
        for i = j:n  // starts at row i = j  
            f(i, j) = (f(i, j-1) - f(i-1, j-1))  // No denominator   
        end 
    end
endfunction 

function [x_new, y_new, s] = EvalF(x, f, n, h)
    x_new = input("Enter x-value of new point to be evaluated: ")
    // s = (x - x1)/h 
    s = (x_new - x(1))/h
    // f(x1) + \Delta f(x1) * s 
    y_new = f(1, 1) + (f(2, 2) * s) 
    // for-loop starts at \Delta^2 f(x1)
    for j = 3:n   
        Sum = s

        prodfactorial = j-1  // starts at 2
        fixednumber = prodfactorial 
        // factorial starts at 2!  
        for i = 1:fixednumber-1  
            prodfactorial = prodfactorial * (fixednumber - i)

        end 

        // for j = 3, j-1 = 2, m=3-2=1 then x * (x-1) \Delta^2
        // for j = 4, j-1 = 3, m=4-2=2, m=4-3=1 then x * (x-1) * (x-2) \Delta^3
        // for j = 5, j-1 = 4, m=5-2=3, m=5-3=2, m=5-4=1 then x*(x-1)*(x-2)*(x-3) \Delta^4
        for i = 2:j-1
            minuend = j-i
            Sum = Sum * (s - minuend)

        end 
        y_new = y_new + ((f(j, j) * Sum) / prodfactorial)

    end 
endfunction 

function P = forsymbolic(x, f, n, h)
    // s = (x-x1)/h
    P = f(1, 1) + (f(2, 2) * poly(0, "s"))  // poly(0, "s") <- (s-0) equal to s
    for j = 3:n 
        Sum = poly(0, "s")

        prodfactorial = j-1  // starts at 2
        fixednumber = prodfactorial 
        // factorial starts at 2!  
        for i = 1:fixednumber-1  
            prodfactorial = prodfactorial * (fixednumber - i)

        end 

        for i = 2:j-1
            minuend = j-i
            Sum = Sum * poly(minuend, "s")

        end 
        P = P + ((f(j, j) * Sum) / prodfactorial)

    end 
endfunction 

function [f, P, y_new, s] = NFDsolver()
    [x, y, n, h] = forbackdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    f = tableNFD(x, y, n)
    P = forsymbolic(x, f, n)
    mprintf("Your Newton Forward Difference Table is given by\n")
    disp(f)

    [x_new, y_new, s] = EvalF(x, f, n, h)
    mprintf("Interpolated Polynomial: ")
    disp(P)
    mprintf("h = %.4f\n", h)
    mprintf("s = %.4f\n", s)
    mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            [x_new, y_new] = EvalF(x, f, n, h)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        elseif (str == "2") then
            [x, y, n, h] = forbackdatapointsInput()
            mprintf("Your datapoints:\nx = ")
            disp(x)
            mprintf("y = ")
            disp(y)

            f = tableNFD(x, y, n)
            P = forsymbolic(x, f, n)
            mprintf("Your Newton Forward Difference Table is given by\n")
            disp(f)

            [x_new, y_new, s] = EvalF(x, f, n, h)
            mprintf("Interpolated Polynomial: ")
            disp(P)
            mprintf("h = %.4f\n", h)
            mprintf("s = %.4f\n", s)
            mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)

        else 
            mprintf("Goodbye!\nType [f, P, y_new, s] = NFDsolver() to call us again.\n")
            mprintf("NFD table is saved in variable f as a matrix\n")
            mprintf("Interpolated polynomial is saved in variable P\n")  // use horner(P, s-value)
            mprintf("s-value for interpolated polynomial P is saved in variable s\n")
            mprintf("y-value of approximated data point is saved in variable y_new")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//[f, P, y_new, s] = NFDsolver()
