// used in root finding methods
function f_str = functionValidator()
    while %T
        // User input
        // input("message displayed to user", "datatype")
        f_str = input("Enter your function in terms of x: ", "string")
        try // tests for errors 
            // deff() takes two strings and builds a callable math function
            // deff("variableName = functionName(x)", "variableName = mathematicalExpression")
            deff("y = f(x)", "y = " + f_str)  // data is saved outside of try scope
            f(1)
            break
        catch // if there is an error catch catches the error
            mprintf("Invalid function! Please try again.\n")
        end
    end
endfunction

// scope of functions are local, must return value of f_str and g_str 
function [f_str, g_str] = AdvancedfunctionValidator()
    while %T
        // User input
        // input("message displayed to user", "datatype")
        f_str = input("Enter your function f(x): ", "string")
        
        try // tests for errors 
            // deff() takes two strings and builds a callable math function
            // deff("variableName = functionName(x)", "variableName = mathematicalExpression")
            deff("y = f(x)", "y = " + f_str)  // data is saved outside of try scope
            f(1)
            break
        catch // if there is an error catch code executes
            mprintf("Invalid function for f(x)! Please try again.\n")
        end
    end

    while %T
        g_str = input("Rewrite f(x) = 0 such that g(x) = x: ", "string") 

        try
            deff("z = h(x)", "z = " + g_str)
            h(1)
            break
        catch 
            mprintf("Invalid function for g(x)! Please try again.\n")
        end
    end 
endfunction

// used in Gauss Jacobi and Seidel
function [A, B, n] = matrixInput()
    // A[] is used exclusively for creating matrices 
    // A(row, column) is used for indexing and accessing elements
    mprintf("Input size of nxn coefficient matrix A and nx1 RHS vector B\n")
    n = input("n = ")
    A = zeros(n, n)
    B = zeros(n, 1)
    
    i = 1
    while (i <= n)
        mprintf("Input elements for Row %d", i)

        // j = [1, 2, 3, 4, 5] a matrix 
        // for-loop assumes value from first element 1 up to last element 5 
        for j = 1:n 
            // msprintf() saves string values
            // x = msprintf("Hello %d", 4.2) -> x has string value "Hello 4.2"
            // x -> displays "Hello 4.2"
            // input(x) -> displays "Hello 4.2" as an entire string and asks for input
            // input() cannot use %f, %d, or etc so we use msprintf()
            x = input(msprintf("Enter value for A(%d, %d): ", i, j))

            while (isempty(x))  // executes when input for A(i, j) is empty 
                mprintf("No numerical value inputted for A(%d, %d)\n", i, j)
                x = input(msprintf("Enter value for A(%d, %d): ", i, j))

            end 
            A(i, j) = x
        end 

        mprintf("You entered for Row %d of A:\n", i)
        disp(A(i, :))

        messenger = msprintf("Are these elements for Row %d correct? (y/n): ", i)
        str = stripblanks(input(messenger, "string"))
        // convstr converts string values to lower-cases or upper-cases 
        // convstr(x, l) -> lower-case ; convstr(x, u) -> upper-case
        str = convstr(str, "l")

        while (str ~= "y" & str ~= "yes" & str ~= "n" & str ~= "no")
            mprintf("Input not recognized!\n")
            str = stripblanks(input("Please re-enter input (y/n): ", "string"))
            str = convstr(str, "l")

        end 
        
        if (str == "y" | str == "yes") then 
            nondiagsum = 0 
            for j = 1:n 
                if (i ~= j) then 
                    nondiagsum = nondiagsum + abs(A(i, j))

                end 
            end 

            if (abs(A(i, i)) < nondiagsum) then 
                mprintf("Coefficient Matrix A is not diagonally dominant!\n")
                mprintf("|A(%i, %i)| = |%.2f| is less than %.2f\nTry again..." ,i ,i, A(i,i), nondiagsum)

            else 
                i = i + 1

            end 
        else 
            mprintf("Try again...")
            A(i, :) = 0  // Resets the elements of the ith row to zeroes 
        end 
    end    
    
    while %T 
        for i = 1:n 
            y = input(msprintf("Enter value for B(%d, %d): ", i, 1))

            while (isempty(y))
                mprintf("No numerical value inputted for B(%d, %d)\n", i, 1)
                y = input(msprintf("Enter value for B(%d, %d): ", i, 1))

            end 

            B(i, 1) = y
        end 

        mprintf("Your values for vector B:\n")
        disp(B)
        str = stripblanks(input("Are these values for vector B correct? (y/n): ", "string"))
        str = convstr(str, "l")

        while (str ~= "y" & str ~= "yes" & str ~= "n" & str ~= "no")
            mprintf("Input not recognized!\n")
            str = stripblanks(input("Please re-enter input (y/n): ", "string"))
            str = convstr(str, "l")

        end 

        if (str == "y" | str == "yes") then 
            break

        else 
            mprintf("Input your elements for vector B again: ")
            B = zeros(n, 1)
        end 
    end 
endfunction

// used in LU-decomposition
function [A, n] = matrixInputLU()
    // A[] is used exclusively for creating matrices 
    // A(row, column) is used for indexing and accessing elements
    mprintf("Input size of nxn matrix A\n")
    n = input("n = ")

    while (n < 0)
        mprintf("n cannot be a negative number!")
        n = input("n = ")

    end 

    while (n ~= int(n))
        mprintf("n must be a positive integer!")
        n = input("n = ")

    end 

    A = zeros(n, n)
    i = 1
    while (i <= n)
        mprintf("Input elements for Row %d", i)

        // j = [1, 2,..., n] a matrix 
        // for-loop assumes value from first element 1 up to last element n 
        for j = 1:n 
            // msprintf() saves string values
            // x = msprintf("Hello %d", 4.2) -> x has string value "Hello 4.2"
            // x -> displays "Hello 4.2"
            // input(x) -> displays "Hello 4.2" as an entire string and asks for input
            // input() cannot use %f, %d, or etc so we use msprintf()
            x = input(msprintf("Enter value for A(%d, %d): ", i, j))

            while (isempty(x))  // executes when input for A(i, j) is empty 
                mprintf("No numerical value inputted for A(%d, %d)\n", i, j)
                x = input(msprintf("Enter value for A(%d, %d): ", i, j))

            end 
            A(i, j) = x
        end 

        mprintf("You entered for Row %d:\n", i)
        disp(A(i, :))

        messenger = msprintf("Are these elements for Row %d correct? (y/n): ", i)
        str = stripblanks(input(messenger, "string"))
        // convstr converts string values to lower-cases or upper-cases 
        // convstr(x, l) -> lower-case ; convstr(x, u) -> upper-case
        str = convstr(str, "l")

        while (str ~= "y" & str ~= "yes" & str ~= "n" & str ~= "no")
            mprintf("Input not recognized!\n")
            str = stripblanks(input("Please re-enter input (y/n): ", "string"))
            str = convstr(str, "l")

        end 
        
        if (str == "y" | str == "yes") then 
            i = i + 1 
        else 
            mprintf("Try again...")
            A(i, :) = 0  // Resets the elements of the ith row to zeroes 
        end 
    end     
endfunction

// used in Newton Divided Difference 
function [x, y, n] = NDDdatapointsInput()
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
            x_datapoint = input(msprintf("Enter value for datapoint x%d: ", i))

            while (isempty(x_datapoint))
                msprintf("No numerical value inputted for x%d\n", i)
                x_datapoint = input(msprintf("Enter value for x%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            x(i) = x_datapoint 

        end

        // user input for y-values
        for i = 1:n 
            y_datapoint = input(msprintf("Enter value for datapoint y%d: ", i))

            while (isempty(y_datapoint))
                msprintf("No numerical value inputted for y%d", i)
                y_datapoint = input(msprintf("Enter value for y%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            y(i) = y_datapoint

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

// used in Newton Forward and Backward Difference and Derivatives 
function [x, y, n, h] = forbackdatapointsInput()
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

    while %T
        mprintf("Input first datapoint x1: ")
        x1 = input("x1 = ")

        mprintf("Input difference/distance between data points h: ")
        h = input("h = ")

        x = zeros(1, n)
        x(1) = x1

        for i = 2:n
            x(i) = x(i-1) + h 

        end 
        mprintf("x-values of your data points: ")
        disp(x)

        strx = stripblanks(input("Are these x-values correct? (y/n): ", "string"))
        strx = convstr(strx, "l")

        while (strx ~= "y" & strx ~= "yes" & strx ~= "n" & strx ~= "no")
            mprintf("Input not recognized!\n")
            strx = stripblanks(input("Please re-enter input (y/n): ", "string"))
            strx = convstr(strx, "l")

        end 

        if (strx == "y" | strx == "yes") then
            break
            
        else 
            // while loop continues 

        end 
    end 

    while %T
        y = zeros(1,n)

        for i = 1:n 
            y_datapoint = input(msprintf("Enter value for datapoint y%d: ", i))

            while (isempty(y_datapoint))
                msprintf("No numerical value inputted for y%d", i)
                y_datapoint = input(msprintf("Enter value for y%d: ", i))

            end 

            y(i) = y_datapoint

        end
        mprintf("y = ")
        disp(y)

        stry = stripblanks(input("Are these y-values correct? (y/n): ", "string"))
        stry = convstr(stry, "l")

        while (stry ~= "y" & stry ~= "yes" & stry ~= "n" & stry ~= "no")
            mprintf("Input not recognized!\n")
            stry = stripblanks(input("Please re-enter input (y/n): ", "string"))
            stry = convstr(stry, "l")

        end 

        if (stry == "y" | stry == "yes") then
            break
            
        else 
            // while loop continues 

        end 
    end
endfunction

// used in spline interpolation 
function [x, y, n] = SplinedatapointsInput()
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
            x_datapoint = input(msprintf("Enter value for datapoint x%d: ", i))

            while (isempty(x_datapoint))
                msprintf("No numerical value inputted for x%d\n", i)
                x_datapoint = input(msprintf("Enter value for x%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            x(i) = x_datapoint 

        end

        // user input for y-values
        for i = 1:n 
            y_datapoint = input(msprintf("Enter value for datapoint y%d: ", i))

            while (isempty(y_datapoint))
                msprintf("No numerical value inputted for y%d", i)
                y_datapoint = input(msprintf("Enter value for y%d: ", i))

            end 

            // Scilab matrices indexes from top to bottom then next column
            y(i) = y_datapoint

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
            // arrange x-values and corresponding y-values from lowest to highest
            for i = 1:n-1 
                // m = 1, 2,..., n-1 when i = 1 
                // m = 1, 2,..., n-2 when i = 2
                // ...
                // m = n-(n-1) = 1 at the iteration i = n-1
                // the endpoint of m is n-i for the current index of i
                for m = 1:n-i
                    if (x(i) > x(i+m)) then
                        x_current = x(i)
                        x_subseq = x(i+m)
                        x(i) = x_subseq 
                        x(i+m) = x_current
                        
                        y_current = y(i)
                        y_subseq = y(i+m)
                        y(i) = y_subseq
                        y(i+m) = y_current
                        
                    end 
                end 
            end 
            mprintf("Sorting x data points in ascending order:\nx = ")
            disp(x)
            mprintf("y = ")
            disp(y)

            break  // while loop ends
            
        else 
            // while loop continues 

        end 
    end 
endfunction
