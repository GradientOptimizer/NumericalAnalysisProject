//clear 
//clc 

function [x, y, n] = LagdatapointsInput()
    while %T
        mprintf("Input number of datapoints n: ")
        n = input("n = ")

        while (n < 0)
            mprintf("n cannot be a negative number!")
            n = input("n = ")

        end 

        while (n ~= int(n))
            mprintf("n must be a positive integer!")
            n = input("n = ")

        end 

        x = zeros(1,n)
        y = zeros(1,n)
        // user input for x-values
        for i = 1:n 
            xpoint = input(msprintf("Enter value for datapoint x%d: ", i))

            while (isempty(xpoint))
                msprintf("No numerical value inputted for x%d\n", i)
                xpoint = input(msprintf("Enter value for x%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            x(i) = xpoint 

        end

        // user input for y-values
        for i = 1:n 
            ypoint = input(msprintf("Enter value for datapoint y%d: ", i))

            while (isempty(ypoint))
                msprintf("No numerical value inputted for y%d", i)
                ypoint = input(msprintf("Enter value for y%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            y(i) = ypoint

        end
        mprintf("Your datapoints:\nx = ")
        disp(x)
        mprintf("y = ")
        disp(y)
        
        str = stripblanks(input("Are these values correct? (y/n): ", "string"))
        str = convstr(str, "l")

        while (str ~= "y" & str ~= "yes" & str ~= "n" & str ~= "no")
            mprintf("Input not recognized!\n")
            str = stripblanks(input("Please re-enter input (y/n): ", "string"))
            str = convstr(str, "l")

        end 

        if (str == "y" | str == "yes") then
            break
            
        else 
            // while loop continues 

        end 
    end 
endfunction

function y_new = Leval(x, y, n)
    x_new = input("Enter x-value of new point to be evaluated: ")
    y_new = 0
    for i = 1:n 
        L = 1
        for j = 1:n
            if (j ~= i) then 
                L = L * ( (x_new - x(j)) / (x(i) - x(j)) )

            end 
        end 
        y_new = y_new + y(i) * L
    end 
    mprintf("Approximated data point (x, y) = (%.4f, %.4f)", x_new, y_new)
endfunction

function P = Lsymbolic(x, y, n)
    // Let m be an integer or float,
    // poly(m, "x", "c") -> m (a constant)
    P = poly(0, "x", "c")  // -> 0 (outputs a constant zero) 
    for i = 1:n 
        L = poly(1, "x", "c") // -> 1 (outputs a constant one) 
        for j = 1:n 
            if (j ~= i) then
                // Let m be an integer or float,
                // poly(m, "x") -> x - m
                L = L * ( poly(x(j), "x") / (x(i) - x(j)) ) 
                
            end 
        end 
        P = P + y(i) * L 
    end 
    mprintf("Interpolated Polynomial: ")
    disp(P)
endfunction

function [y_new, P] = Lagsolver() 
    [x, y, n] = LagdatapointsInput()
    mprintf("Your datapoints:\nx = ")
    disp(x)
    mprintf("y = ")
    disp(y)

    P = Lsymbolic(x, y, n)
    y_new = Leval(x, y, n)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            y_new = Leval(x, y, n)

        elseif (str == "2") then
            [x, y, n] = LagdatapointsInput()
            mprintf("Your datapoints:\nx = ")
            disp(x)
            mprintf("y = ")
            disp(y)

            P = Lsymbolic(x, y, n)
            y_new = Leval(x, y, n)

        else 
            mprintf("Goodbye!\nType [y_new, P] = Lagsolver() to call us again.\n")
            mprintf("Interpolated polynomial is saved in variable P\n")  // use horner(P, x-value)
            mprintf("y-value of approximated data point is saved in variable y_new")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//[y_new, P] = Lagsolver()
