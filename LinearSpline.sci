//clear 
//clc 

function lspline = linearEval(x, y, n)
    x_new = input("Enter x-value of new point to be evaluated: ")

    while (x(1) > x_new | x_new > x(i+1))  
        mprintf("Your x-value must be within the interval [%.4f, %.4f]", x(1), (x(i+1)))
        x_new = input("Enter x-value again: ")

    end 

    lspline = 0
    for i = 1:n-1
        // interval x(i) <= x <= x(i+1)
        if (x(i) <= x_new & x_new <= x(i+1)) then
            lspline = y(i) + (((y(i+1) - y(i)) / (x(i+1) - x(i))) * (x_new - x(i)))
       
        end 
    end 
    mprintf("S(%.4f) = ", x_new)
    disp(lspline)

endfunction

// list() is a function that accepts elements and 
// outputs a list containing said elements 
// lstcat(L, e) short for listconcatenation 
// where L is a list and e is an element added to the list 
// we can add several elements to a list by using lstcat(L, list(x1,x2,...,xn))

function P = linearSymbolic(x, y, n) 
    P = list()  // empty list 
    for i = 1:n-1 
        // poly(x(i), "x") -> (x - x(i))
        P(i) = y(i) + (((y(i+1) - y(i)) / (x(i+1) - x(i))) * poly(x(i), "x"))
        mprintf("S%i(x) = ", i)  // %i -> integer datatype 
        disp(P(i))
        mprintf("Interval of S%i(x): %.2f <= x <= %.2f\n", i, x(i), x(i+1))

    end 
endfunction

function lspline = linearIntsolver()
    [x, y, n] = SplinedatapointsInput()
    lspline = linearEval(x, y, n)
    P = linearSymbolic(x, y, n)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            lspline = linearEval(x, y, n) 

        elseif (str == "2") then
            [x, y, n] = SplinedatapointsInput()
            lspline = linearEval(x, y, n)
            P = linearSymbolic(x, y, n)

        else 
            mprintf("Goodbye!\nType lspline = linearIntsolver() to call us again.\n")
            mprintf("S(x) is saved in variable lspline")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//lspline = linearIntsolver()
