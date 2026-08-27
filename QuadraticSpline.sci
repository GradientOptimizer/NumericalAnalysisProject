//clear 
//clc 

function qspline = quadEval(x, y, n)
    x_new = input("Enter x-value of new point to be evaluated: ")

    while (x(1) > x_new | x_new > x(i+1))  
        mprintf("Your x-value must be within the interval [%.4f, %.4f]", x(1), (x(i+1)))
        x_new = input("Enter x-value again: ")

    end 

    b = zeros(1:n)
    c = zeros(1:n)  // c(1) = 0 

    b(1) = (y(2) - y(1)) / (x(2) - x(1))
    for i = 1:n-1 
        // skipped only on the first index i = 1
        if (i >= 2) then 
            c(i) = (y(i+1) - y(i) - b(i)*(x(i+1) - x(i))) / (x(i+1) - x(i))^2 

        end 
        b(i+1) = b(i) + 2*c(i)*(x(i+1) - x(i))

        if (x(i) <= x_new & x_new <= x(i+1)) then 
            qspline = y(i) + b(i)*(x_new - x(i)) + c(i)*(x_new - x(i))^2

        end 
    end 
    mprintf("S(%.4f) = ", x_new)
    disp(qspline)
    
endfunction

function P = quadSymbolic(x, y, n)
    P = list()  // empty list
    b = zeros(1:n)
    c = zeros(1:n)  // c(1) = 0 

    b(1) = (y(2) - y(1)) / (x(2) - x(1))
    for i = 1:n-1 
        if (i >= 2) then 
            c(i) = (y(i+1) - y(i) - b(i)*(x(i+1) - x(i))) / (x(i+1) - x(i))^2 

        end 
        b(i+1) = b(i) + 2*c(i)*(x(i+1) - x(i))

        P(i) = y(i) + b(i) * poly(x(i), "x") + c(i) * (poly(x(i), "x"))^2
        mprintf("S%i(x) = ", i)  // %i -> integer datatype 
        disp(P(i))
        mprintf("Interval of S%i(x): %.2f <= x <= %.2f\n", i, x(i), x(i+1))

    end 
endfunction

function qspline = quadIntsolver()
    [x, y, n] = SplinedatapointsInput()
    qspline = quadEval(x, y, n)
    P = quadSymbolic(x, y, n)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            qspline = quadEval(x, y, n) 

        elseif (str == "2") then
            [x, y, n] = SplinedatapointsInput()
            qspline = quadEval(x, y, n)
            P = quadSymbolic(x, y, n)

        else 
            mprintf("Goodbye!\nType qspline = quadIntsolver() to call us again.\n")
            mprintf("S(x) is saved in variable qspline")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//qspline = quadIntsolver()
