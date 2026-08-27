clear 
clc 

funcprot(0) // ignores trivial warning when mathematical function f(x) is redefined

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

// Bisection(x_0, x_1, tolerance, max number of iterations)
function x = Bisection(a, b, eps, N)
    i = 0

    while (f(a)*f(b) >= 0)
        mprintf("f(a) = %f and f(b) = %f", f(a), f(b))
        mprintf("\nf(a) and f(b) must have opposite signs!\nTry other values for a and b\nUser Input:")
        a = input("a = ")
        b = input("b = ")
    end 

    // i, a, b, c, |f(c)|, |b-a|, f(a), f(b), f(a)*f(b), f(c)
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "c","|f(c)|", "|b-a|", "f(a)", "f(b)", "f(a)*f(b)", "f(c)")
    // if f(a)*f(c) < 0 then f(b)*f(c) >= 0
    // if f(b)*f(c) < 0 then f(a)*f(c) >= 0
    while (i < N)
        c = (a+b)/2
        if (abs(b-a) < eps | abs(f(c)) < eps) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            break
        elseif (f(a)*f(c) < 0) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            b = c 
        elseif (f(b)*f(c) < 0) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            a = c 
        else
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c)) 
            mprintf("Last iteration of f(a) and f(b) is greater 0\nleading to early termination\n")
            break
        end
        
        i = i + 1
    end
    mprintf("x is approximately %.8f\n", c)
    x = c
endfunction

function x = Bisolver()
    f_str = functionValidator()
    deff("y = f(x)", "y = " + f_str)

    x_0 = input("Input initial guess for a: ")
    x_1 = input("Input initial guess for b: ")
    epsilon = input("Input tolerance epsilon: ")
    iterations = input("Input maximum number of iterations: ")

    x = Bisection(x_0, x_1, epsilon, iterations)

    mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
    asker = input("User Input: ", "string")

    function asker = askUser()
        while (asker ~= "1" & asker ~= "2" & asker ~= "3")
            mprintf("User Error; Wrong Input!\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program\n")
            asker = input("User Input: ", "string")

        end
    endfunction

    while %T // %T runs forever until break while; %T means "while True" 
        asker = askUser()

        if (asker == "1") then 
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Bisection(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        elseif (asker == "2") then
            f_str = functionValidator()
            deff("y = f(x)", "y = " + f_str)
        
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Bisection(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        else
            mprintf("Goodbye!\nType x = Bisolver() to call us again.\nSolution is saved in variable x")
            break

        end
    end 
endfunction

function x = Secant(a, b, eps, N)
    i = 0
    // i, a, b, c, |f(c)|, |b-a|, f(a), f(b), f(c)
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "c", "|f(c)|", "|b-a|", "f(a)", "f(b)", "f(c)")
    
    while (i < N)
        c = ((a*f(b)) - (b*f(a))) / (f(b) - f(a))
        if (abs(a-b) < eps | abs(f(c)) < eps) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(c))
            break
        
        else
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(c))
        
        end 

        i = i + 1
        a = c 
    end 
    mprintf("x is approximate %.8f\n", c)
    x = c
endfunction 

function x = Secantsolver()
    f_str = functionValidator()
    deff("y = f(x)", "y = " + f_str)

    x_0 = input("Input initial guess for a: ")
    x_1 = input("Input initial guess for b: ")
    epsilon = input("Input tolerance epsilon: ")
    iterations = input("Input maximum number of iterations: ")

    x = Secant(x_0, x_1, epsilon, iterations)

    mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
    asker = input("User Input: ", "string")

    function asker = askUser()
        while (asker ~= "1" & asker ~= "2" & asker ~= "3")
            mprintf("User Error; Wrong Input!\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program\n")
            asker = input("User Input: ", "string")

        end
    endfunction

    while %T // %T runs forever until break; while %T means "while True" 
        asker = askUser()

        if (asker == "1") then 
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Secant(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        elseif (asker == "2") then
            f_str = functionValidator()
            deff("y = f(x)", "y = " + f_str)
        
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Secant(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        else
            mprintf("Goodbye!\nType x = Secantsolver() to call us again.\nSolution is saved in variable x")
            break

        end
    end 
endfunction

function x = Falsi(a, b, eps, N)
    i = 0

    while (f(a)*f(b) >= 0)
        mprintf("f(a) = %f and f(b) = %f", f(a), f(b))
        mprintf("\nf(a) and f(b) must have opposite signs!\nTry other values for a and b\nUser Input:")
        a = input("a = ")
        b = input("b = ")
    end 

    // i, a, b, c, |f(c)|, |b-a|, f(a), f(b), f(a)*f(b), f(c)
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "c","|f(c)|", "|b-a|", "f(a)", "f(b)", "f(a)*f(b)", "f(c)")
    // if f(a)*f(c) < 0 then f(b)*f(c) >= 0
    // if f(b)*f(c) < 0 then f(a)*f(c) >= 0
    while (i < N)
        c = ((a*f(b)) - (b*f(a))) / (f(b) - f(a))
        if (abs(b-a) < eps | abs(f(c)) < eps) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            break
        elseif (f(a)*f(c) < 0) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            b = c 
        elseif (f(b)*f(c) < 0) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            a = c 
        else
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c)) 
            mprintf("Last iteration of f(a) and f(b) is greater 0\nleading to early termination\n")
            break
        end
        
        i = i + 1
    end
    mprintf("x is approximately %.8f\n", c)
    x = c
endfunction

function x = Falsisolver()
    f_str = functionValidator()
    deff("y = f(x)", "y = " + f_str)

    x_0 = input("Input initial guess for a: ")
    x_1 = input("Input initial guess for b: ")
    epsilon = input("Input tolerance epsilon: ")
    iterations = input("Input maximum number of iterations: ")

    x = Falsi(x_0, x_1, epsilon, iterations)

    mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
    asker = input("User Input: ", "string")

    function asker = askUser()
        while (asker ~= "1" & asker ~= "2" & asker ~= "3")
            mprintf("User Error; Wrong Input!\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program\n")
            asker = input("User Input: ", "string")

        end
    endfunction

    while %T // %T runs forever until break while; %T means "while True" 
        asker = askUser()

        if (asker == "1") then 
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Falsi(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        elseif (asker == "2") then
            f_str = functionValidator()
            deff("y = f(x)", "y = " + f_str)
        
            x_0 = input("Input initial guess for a: ")
            x_1 = input("Input initial guess for b: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Falsi(x_0, x_1, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        else
            mprintf("Goodbye!\nType x = Falsisolver() to call us again.\nSolution is saved in variable x")
            break

        end
    end 
endfunction

function x = Newton(a, eps, N)
    i = 0
    h = 1e-15  // the infinitesimal delta x
    // i, a, b, |f(b)|, |b-a|, f(a), f(b), dxf(a)
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "|f(b)|", "|b-a|", "f(a)", "f(b)", "dxf(a)")

    while (i < N)
        dxf = (f(a+h) - f(a))/h  // limit definition of the derivative 
        b = a - (f(a)/dxf)

        if (abs(f(b)) < eps | abs(b-a) < eps) then 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, abs(f(b)), abs(b-a), f(a), f(b), dxf)
            break
        else 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, abs(f(b)), abs(b-a), f(a), f(b), dxf)
        end 
        i = i + 1
        a = b 
    end 
    mprintf("x is approximately %.8f\n", b)
    x = b
endfunction

function x = Newtonsolver()
    f_str = functionValidator()
    deff("y = f(x)", "y = " + f_str)

    x_0 = input("Input initial guess x_0: ")
    epsilon = input("Input tolerance epsilon: ")
    iterations = input("Input maximum number of iterations: ")

    x = Newton(x_0, epsilon, iterations)

    mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
    asker = input("User Input: ", "string")

    function asker = askUser()
        while (asker ~= "1" & asker ~= "2" & asker ~= "3")
            mprintf("User Error; Wrong Input!\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program\n")
            asker = input("User Input: ", "string")

        end
    endfunction

    while %T // %T runs forever until break; while %T means "while True" 
        asker = askUser()

        if (asker == "1") then 
            x_0 = input("Input initial guess x_0: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Newton(x_0, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        elseif (asker == "2") then
            f_str = functionValidator()
            deff("y = f(x)", "y = " + f_str)
        
            x_0 = input("Input initial guess x_0: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = Newton(x_0, epsilon, iterations)

            mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
            asker = input("User Input: ", "string")

        else
            mprintf("Goodbye!\nType x = Newtonsolver() to call us again.\nSolution is saved in variable x")
            break

        end
    end 
endfunction

function x = FPI(a, eps, N)
    i = 0
    // i, a, b, |f(b)|, |b-a|, g(a), g(b)
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "|f(b)|", "|b-a|", "g(a)", "g(b)")
    
    while (i < N)
        b = h(a)

        if (abs(f(b)) < eps | abs(b-a) < eps) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, abs(f(b)), abs(b-a), h(a), h(b))
            break
        else 
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, a, b, abs(f(b)), abs(b-a), h(a), h(b))
        end 
        i = i + 1 
        a = b
    end 
    mprintf("x is approximately %.8f\n", b)
    x = b
endfunction

function x = FPIsolver()
    [f_str, g_str] = AdvancedfunctionValidator()
    deff("y = f(x)", "y = " + f_str)
    deff("z = h(x)", "z = " + g_str)
    
    x_0 = input("Input initial guess x_0: ")
    epsilon = input("Input tolerance epsilon: ")
    iterations = input("Input maximum number of iterations: ")
    x = FPI(x_0, epsilon, iterations)
    
    mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
    asker = stripblanks(input("User Input: ", "string"))
    while %T // %T runs forever until break; while %T means "while True" 
        while (asker ~= "1" & asker ~= "2" & asker ~= "3")
            mprintf("User Error; Wrong Input!\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program\n")
            asker = stripblanks(input("User Input: ", "string"))
        
        end

        if (asker == "1") then 
            x_0 = input("Input initial guess x_0: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = FPI(x_0, epsilon, iterations)
        
        elseif (asker == "2") then
            [f_str, g_str] = AdvancedfunctionValidator()

            deff("y = f(x)", "y = " + f_str)
            deff("z = h(x)", "z = " + g_str)
       
            x_0 = input("Input initial guess x_0: ")
            epsilon = input("Input tolerance epsilon: ")
            iterations = input("Input maximum number of iterations: ")
            x = FPI(x_0, epsilon, iterations)
        else
            mprintf("Goodbye!\nType x = FPIsolver() to call us again.\nSolution is saved in variable x")
            break

        end
        mprintf("Message to User:\nPress 1 to try other parameters\nPress 2 to try another function\nPress 3 to end program")
        asker = stripblanks(input("User Input: ", "string"))

    end 
endfunction

function [L, U] = Doolittle(A, n)
    Ld = eye(n, n)
    Ud = zeros(n, n)

    for i = 1:n 
        for j = 1:n
            subtrahend = 0
            
            for k = 1:n
                subtrahend = subtrahend + Ld(i, k) * Ud(k, j)  

            end 
            delta_A = A(i, j) - subtrahend

            if (i <= j) then 
                Ud(i, j) = delta_A / Ld(i, i)

            else // i > j
                Ld(i, j) = delta_A / Ud(j, j)

            end 
        end 
    end    
    D = Ld*Ud
    mprintf("Doolittles Algorithm\n")
    mprintf("\nmatrix L\n")
    disp(Ld)
    mprintf("\nmatrix U\n")
    disp(Ud)
    mprintf("\nmatrix multiplication of LU\n")
    disp(D)

    // Output Validator
    // There may be inprecisions due to floating-point arithmetic error
    if (max(abs(A - D)) < 1e-10) then
        mprintf("LU = A for Doolittles algorithm\n")
        mprintf("Output saved to variables L and U")
        L = Ld
        U = Ud

    else 
        mprintf("Algorithm is incorrect for Doolittles, session terminated")
        abort  // stops script entirely

    end 
endfunction

function [L, U] = Crout(A, n) 
    Lc = zeros(n, n)
    Uc = eye(n, n)

    for i = 1:n 
        for j = 1:n
            subtrahend = 0
            
            for k = 1:n
                subtrahend = subtrahend + Lc(i, k) * Uc(k, j)  

            end 
            delta_A = A(i, j) - subtrahend

            if (i >= j) then 
                Lc(i, j) = delta_A / Uc(j, j)

            else // i < j
                Uc(i, j) = delta_A / Lc(i, i)

            end 
        end 
    end    
    C = Lc*Uc
    mprintf("Crouts Algorithm\n")
    mprintf("\nmatrix L\n")
    disp(Lc)
    mprintf("\nmatrix U\n")
    disp(Uc)
    mprintf("\nmatrix multiplication of LU\n")
    disp(C)

    // Output Validator
    // There may be inprecisions due to floating-point arithmetic error
    if (max(abs(A - C)) < 1e-10) then
        mprintf("LU = A for Crouts algorithm\n")
        mprintf("Output saved to variables L and U")
        L = Lc
        U = Uc

    else 
        mprintf("Algorithm is incorrect for Crouts, session terminated")
        abort  // stops script entirely

    end 
endfunction

function [L,U] = LUsolver()
    [A, n] = matrixInputLU()
    mprintf("Your matrix A is\n")
    disp(A)

    mprintf("Press 1 for Doolittle (Ones for diagonal of matrix L)\n")
    mprintf("Press 2 for Crout (Ones for diagonal of matrix U)\n")
    str = stripblanks(input("User Input: ", "string"))

    while (str ~= "1" & str ~= "2")
        mprintf("Incorrect input!")
        str = stripblanks(input("Enter input again: ", "string"))

    end 

    if (str == "1") then
        [L, U] = Doolittle(A, n)
    
    else  // if str == "2" 
        [L, U] = Crout(A, n)

    end 
    mprintf("\nMessage to User:\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T 
        while (str ~= "1" & str ~= "2" & str ~= "3" & str ~= "4")
            mprintf("User Error; Wrong Input!\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then
            [L, U] = Doolittle(A, n)

        elseif (str == "2") then 
            [L, U] = Crout(A, n)

        elseif (str == "3") then 
            [A, n] = matrixInputLU()
            mprintf("Your matrix A is\n")
            disp(A)

        else 
            mprintf("Goodbye!\nType [L, U] = LUsolver() to call us again.\n")
            mprintf("LU-Decomposition saved in variables L and U")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

function vx = Seidel(A, B, n)
    vx = zeros(n, 1)
    
    header = msprintf("%-20s", "index")
    for i = 1:n 
        header = header + msprintf("%-20s", "x" + string(i))
    end 
    mprintf("%s\n", header)

    index = 0
    output = msprintf("%-20.8g", index)
    for i = 1:n 
        output = output + msprintf("%-20.8g", vx(i, 1))
    end 
    mprintf("%s\n", output)  

    index = index + 1
    while (index <= 20)  // 20 iterations
        output = msprintf("%-20.8g", index)

        for i = 1:n 
            summation = 0
            
            for k = 1:n
                if (k ~= i) then
                    summation = summation + A(i, k) * vx(k, 1)
                end 
            end 
            vx(i, 1) = (B(i, 1) - summation) / A(i, i) 
            output = output + msprintf("%-20.8g", vx(i, 1))
        end
        mprintf("%s\n", output)
        index = index + 1

    end  
endfunction

function vx = Jacobi(A, B, n)
    vx = zeros(n, 1)
    
    header = msprintf("%-20s", "index")
    for i = 1:n 
        header = header + msprintf("%-20s", "x" + string(i))
    end 
    mprintf("%s\n", header)

    index = 0
    output = msprintf("%-20.8g", index)
    for i = 1:n 
        output = output + msprintf("%-20.8g", vx(i, 1))
    end 
    mprintf("%s\n", output)  

    index = index + 1
    while (index <= 20)  // 20 iterations
        output = msprintf("%-20.8g", index)
        vx_previous = vx

        for i = 1:n 
            summation = 0
            
            for k = 1:n
                if (k ~= i) then
                    summation = summation + A(i, k) * vx_previous(k, 1)
                end 
            end 
            vx(i, 1) = (B(i, 1) - summation) / A(i, i) 
            output = output + msprintf("%-20.8g", vx(i, 1))
        end
        mprintf("%s\n", output)
        index = index + 1

    end  
endfunction

function vx = GaussSolver()

    [A, B, n] = matrixInput()
    mprintf("Your coefficient matrix A is\n")
    disp(A)
    mprintf("Your RHS matrix B is\n")
    disp(B)

    mprintf("Press 1 for Gauss Jacobi\n")
    mprintf("Press 2 for Gauss Seidel\n")
    str = stripblanks(input("User Input: ", "string"))

    while (str ~= "1" & str ~= "2")
        mprintf("Incorrect input!")
        str = stripblanks(input("Enter input again ", "string"))

    end 

    if (str == "1") then 
        vx = Jacobi()

    else  // if str == "2"
        vx = Seidel()

    end 

    mprintf("\nMessage to User:\nPress 1 to try Gauss Jacobi\nPress 2 to try Gauss Seidel\nPress 3 to try other matrices A and B\nPress 4 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T 
        while (str ~= "1" & str ~= "2" & str ~= "3" & str ~= "4")
            mprintf("User Error; Wrong Input!\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then
            vx = Jacobi()

        elseif (str == "2") then 
            vx = Seidel()

        elseif (str == "3") then 
            [A, B, n] = matrixInput()
            mprintf("Your coefficient matrix A is\n")
            disp(A)
            mprintf("Your RHS matrix B is\n")
            disp(B)

        else 
            mprintf("Goodbye!\nType vx = GaussSolver() to call us again.\n")
            mprintf("Solution saved in variable vx")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to try Gauss Jacobi\nPress 2 to try Gauss Seidel\nPress 3 to try other matrices A and B\nPress 4 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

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
                L = L * ( poly(x(j), "x") * (1/(x(i) - x(j))) ) 
                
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

function lspline = linearEval(x, y, n)
    x_new = input("Enter x-value of new point to be evaluated: ")

    while (x(1) > x_new | x_new > x(n))  
        mprintf("Your x-value must be within the interval [%.4f, %.4f]", x(1), (x(n)))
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

function qspline = quadEval(x, y, n)
    x_new = input("Enter x-value of new point to be evaluated: ")

    while (x(1) > x_new | x_new > x(n))  
        mprintf("Your x-value must be within the interval [%.4f, %.4f]", x(1), (x(n)))
        x_new = input("Enter x-value again: ")

    end 

    b = zeros(1, n)
    c = zeros(1, n)  // c(1) = 0 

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
    b = zeros(1, n)
    c = zeros(1, n)  // c(1) = 0 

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

function cspline = cubicEval(x, y, n)
    // a(i) = y(i)
    b = zeros(1:n-1)
    c = zeros(1:n)  // c1 = cn = 0 
    d = zeros(1:n-1)

    // interval of h is 1 <= i <= n-1
    h = zeros(1:n-1)
    for i = 1:n-1  
        h(i) = x(i+1) - x(i)
        // h1 = x2 - x1
        // h2 = x3 - x2 
        // ... 
        // h(n-1) = xn - x(n-1)
    end 

    // Let Thomas(i) denote the i^th coefficient of all the coefficients below
    // we treat Thomas(1) = 0, something we won't use
    alpha = zeros(1:n-1)
    betaa = zeros(1:n-1)
    theta = zeros(1:n-1)
    delta = zeros(1:n-1)

    // Thomas coefficients with interval 2 <= i <= n-1 
    // starts from i = 2 till n-1 since we assume c1 = cn = 0
    for i = 2:n-1  
        alpha(i) = h(i-1)  // starts at alpha(2) = h(1)
        betaa(i) = 2 * (h(i-1) + h(i))
        theta(i) = h(i)
        delta(i) = 3 * ( ((y(i+1) - y(i)) / h(i)) - ((y(i) - y(i-1)) / h(i-1)) )
    end 

    // Forward Substitution
    theta(2) = theta(2) / betaa(2)
    delta(2) = delta(2) / betaa(2)

    for i = 3:n-1
        theta(i) = theta(i) / (betaa(i) - (alpha(i) * theta(i-1)))
        delta(i) = (delta(i) - (alpha(i) * delta(i-1))) / (betaa(i) - (alpha(i) * theta(i-1)))
    end 

    // Backward Substitution
    // 2 <= i <= n-1
    for i = n-1:-1:2  // for i = start at, step, end at
        // starts at c(n-1) = delta(n-1) since c(n) = 0
        c(i) = delta(i) - (theta(i) * c(i+1))
    end  // end of Thomas Algorithm 

    // Now solving for cubic spline coefficients
    // the remaining unsolved coefficients b's and d's have i = 1 to n-1  
    for i = 1:n-1
        b(i) = ((y(i+1) - y(i)) / h(i)) - (c(i)*h(i)) - ((h(i)*(c(i+1) - c(i)))/3)
        d(i) = (c(i+1) - c(i)) / (3*h(i))
    end 

    x_new = input("Enter x-value of new point to be evaluated: ")

    while (x(1) > x_new | x_new > x(i+1))  
        mprintf("Your x-value must be within the interval [%.4f, %.4f]", x(1), (x(i+1)))
        x_new = input("Enter x-value again: ")

    end 

    for i = 1:n-1
        if (x(i) <= x_new & x_new <= x(i+1)) then
            cspline = y(i) + b(i)*(x_new - x(i)) + c(i)*(x_new - x(i))^2 + d(i)*(x_new - x(i))^3
        end 
    end 
    mprintf("S(%.4f) = ", x_new) 
    disp(cspline)
endfunction

function P = cubicSymbolic(x, y, n)
    // a(i) = y(i)
    b = zeros(1:n-1)
    c = zeros(1:n)  // c1 = cn = 0 
    d = zeros(1:n-1)

    // interval of h is 1 <= i <= n-1
    h = zeros(1:n-1)
    for i = 1:n-1  
        h(i) = x(i+1) - x(i)
        // h1 = x2 - x1
        // h2 = x3 - x2 
        // ... 
        // h(n-1) = xn - x(n-1)
    end 

    // Let Thomas(i) denote the i^th coefficient of all the coefficients below
    // we treat Thomas(1) = 0, something we won't use
    alpha = zeros(1:n-1)
    betaa = zeros(1:n-1)
    theta = zeros(1:n-1)
    delta = zeros(1:n-1)

    // Thomas coefficients with interval 2 <= i <= n-1 
    // starts from i = 2 till n-1 since we assume c1 = cn = 0
    for i = 2:n-1  
        alpha(i) = h(i-1)  // starts at alpha(2) = h(1)
        betaa(i) = 2 * (h(i-1) + h(i))
        theta(i) = h(i)
        delta(i) = 3 * ( ((y(i+1) - y(i)) / h(i)) - ((y(i) - y(i-1)) / h(i-1)) )
    end 

    // Forward Substitution
    theta(2) = theta(2) / betaa(2)
    delta(2) = delta(2) / betaa(2)

    for i = 3:n-1
        theta(i) = theta(i) / (betaa(i) - (alpha(i) * theta(i-1)))
        delta(i) = (delta(i) - (alpha(i) * delta(i-1))) / (betaa(i) - (alpha(i) * theta(i-1)))
    end 

    // Backward Substitution
    // 2 <= i <= n-1
    for i = n-1:-1:2  // for i = start at, step, end at
        // starts at c(n-1) = delta(n-1) since c(n) = 0
        c(i) = delta(i) - (theta(i) * c(i+1))
    end  // end of Thomas Algorithm 

    // Now solving for cubic spline coefficients
    // the remaining unsolved coefficients b's and d's have i = 1 to n-1  
    for i = 1:n-1
        b(i) = ((y(i+1) - y(i)) / h(i)) - (c(i)*h(i)) - ((h(i)*(c(i+1) - c(i)))/3)
        d(i) = (c(i+1) - c(i)) / (3*h(i))
    end 

    P = list()
    for i = 1:n-1
        P(i) = y(i) + b(i) * poly(x(i), "x") + c(i) * poly(x(i), "x")^2 + d(i) * poly(x(i), "x")^3
        mprintf("S%i(x) = ", i)
        disp(P(i))
        mprintf("Interval of S%i(x): %.2f <= x <= %.2f\n", i, x(i), x(i+1))
        
    end 
endfunction

function cspline = cubicIntsolver()
    [x, y, n] = SplinedatapointsInput()
    cspline = cubicEval(x, y, n)
    P = cubicSymbolic(x, y, n)

    mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2" & str ~= "3")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            cspline = cubicEval(x, y, n) 

        elseif (str == "2") then
            [x, y, n] = SplinedatapointsInput()
            cspline = cubicEval(x, y, n)
            P = cubicSymbolic(x, y, n)

        else 
            mprintf("Goodbye!\nType cspline = cubicIntsolver() to call us again.\n")
            mprintf("S(x) is saved in variable cspline")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to approximate another data point\nPress 2 to interpolate other polynomials\nPress 3 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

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
    [x_new, y_new, s] = EvalB(x, f, n, h)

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

function [x, y, n, h] = simpdatapointsInput()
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

        y = zeros(1, n)
        for i = 1:n
            y(i) = f(x(i))
        end 
        mprintf("y-values of your data points: ")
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

function [BT, BS13, BS38, CT, CS13, CS38] = Integralsolver()
    f_str = functionValidator()
    deff("y = f(x)", "y = " + f_str)

    [x, y, n, h] = simpdatapointsInput()

    h_basic = (x(n) - x(1)) / 3  

    // Basic Trapezoidal 
    BT = ((x(n) - x(1)) / 2) * (y(1) + y(n))

    // Basic Simpson 1/3 
    z = (x(1) + x(n)) / 2
    BS13 = ((x(n) - x(1)) / 6) * (y(1) + 4*f(z) + y(n))

    // Basic Simpson 3/8
    second = f(x(1) + h_basic)
    third = f(x(1) + 2*h_basic)
    BS38 = (3*h_basic / 8) * (y(1) + 3*second + 3*third + y(n))

    mprintf("Basic Trapezoidal: %.6f\n", BT)
    mprintf("Basic Simpson 1/3: %.6f\n", BS13)
    mprintf("Basic Simpson 3/8: %.6f\n", BS38)

    // Composite Trapezoidal
    summ = 0
    for i = 2:n-1 
        summ = summ + y(i)
    end 
    CT = (h/2) * (y(1) + 2*summ + y(n))

    // Composite Simpson 1/3
    summ = 0
    for i = 2:n-1
        if modulo(i, 2) == 0
            summ = summ + 4*y(i) 
        else
            summ = summ + 2*y(i)
        end 
    end 
    CS13 = (h/3) * (y(1) + summ + y(n))

    // Composite Simpson 3/8
    summ = 0
    for i = 2:n-1 
        if modulo(i-1, 3) == 0 then
            summ = summ + 2*y(i)
        else
            summ = summ + 3*y(i)
        end 
    end 
    CS38 = (3*h/8) * (y(1) + summ + y(n))

    mprintf("Composite Trapezoidal: %.6f\n", CT)
    mprintf("Composite Simpson 1/3: %.6f\n", CS13)
    mprintf("Composite Simpson 3/8: %.6f\n", CS38)
endfunction

function f_str = ODEfunctionValidator()
    while %T
        f_str = input("Enter your function in terms of x and y: ", "string")
        try
            deff("z = f(x, y)", "z = " + f_str)
            f(1, 1)
            break
        catch
            mprintf("Invalid function! Please try again.\n")
        end
    end
endfunction

function [x, y1, iter, h] = ODEdatapointsInput()
    iter = input("Input number of iterations: ")

    while (iter <= 0 | iter ~= int(iter))
        mprintf("iter must be a positive integer!\n")
        iter = input("Input number of iterations: ")
    end

    while %T
        x1 = input("Input first x-datapoint x1: ")
        h = input("Input step size h: ")

        x = zeros(1, iter)
        x(1) = x1
        for i = 2:iter
            x(i) = x(i-1) + h
        end

        mprintf("x-values of your datapoints: ")
        disp(x)

        y1 = input("Input initial condition y1 = ")

        str = stripblanks(input("Are these values correct? (y/n): ", "string"))
        str = convstr(str, "l")

        while (str ~= "y" & str ~= "yes" & str ~= "n" & str ~= "no")
            mprintf("Input not recognized!\n")
            str = stripblanks(input("Please re-enter (y/n): ", "string"))
            str = convstr(str, "l")
        end

        if (str == "y" | str == "yes") then
            break
        end
    end
endfunction

function ODEsolver()
    f_str = ODEfunctionValidator()
    deff("z = f(x, y)", "z = " + f_str)

    [x, y1, iter, h] = ODEdatapointsInput()

    // Euler Method
    mprintf("Euler Method\n")
    yE = zeros(1, iter + 1)
    yE(1) = y1
    mprintf("%-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "delta y = k1", "y_{n+1}")
    for i = 0:iter-1
        k1    = h * f(x(i+1), yE(i+1))
        ynext = yE(i+1) + k1
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yE(i+1), k1, ynext)
        yE(i+2) = ynext
    end

    // Heun Method
    mprintf("\nHeun Method\n")
    yH = zeros(1, iter + 1)
    yH(1) = y1
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1    = h * f(x(i+1), yH(i+1))
        k2    = h * f(x(i+1) + h, yH(i+1) + k1)
        delta = (k1 + k2) / 2
        ynext = yH(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yH(i+1), k1, k2, delta, ynext)
        yH(i+2) = ynext
    end

    // 3rd-Order Runge-Kutta
    mprintf("\n3rd-Order Runge-Kutta\n")
    yRK3 = zeros(1, iter + 1)
    yRK3(1) = y1
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1    = h * f(x(i+1), yRK3(i+1))
        k2    = h * f(x(i+1) + h/3,       yRK3(i+1) + k1/3)
        k3    = h * f(x(i+1) + (2/3)*h,   yRK3(i+1) + (2/3)*k2)
        delta = (k1 + 3*k3) / 4
        ynext = yRK3(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yRK3(i+1), k1, k2, k3, delta, ynext)
        yRK3(i+2) = ynext
    end

    // 4th-Order Runge-Kutta
    mprintf("\n4th-Order Runge-Kutta\n")
    yRK4 = zeros(1, iter + 1)
    yRK4(1) = y1
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "k4", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1    = h * f(x(i+1),       yRK4(i+1))
        k2    = h * f(x(i+1) + h/2, yRK4(i+1) + k1/2)
        k3    = h * f(x(i+1) + h/2, yRK4(i+1) + k2/2)
        k4    = h * f(x(i+1) + h,   yRK4(i+1) + k3)
        delta = (k1 + 2*k2 + 2*k3 + k4) / 6
        ynext = yRK4(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yRK4(i+1), k1, k2, k3, k4, delta, ynext)
        yRK4(i+2) = ynext
    end
endfunction

// Modified Euler
function df_str = ODEdfValidator()
    while %T
        df_str = input("Enter the first total derivative df(x,y): ", "string")
        try
            deff("z = df(x, y)", "z = " + df_str)
            df(1, 1)
            break
        catch
            mprintf("Invalid function! Please try again.\n")
        end
    end
endfunction


function ddf_str = ODEddfValidator()
    while %T
        ddf_str = input("Enter the second total derivative ddf(x,y): ", "string")
        try
            deff("z = ddf(x, y)", "z = " + ddf_str)
            ddf(1, 1)
            break
        catch
            mprintf("Invalid function! Please try again.\n")
        end
    end
endfunction


function dxModifiedEulerSolver()
    f_str = ODEfunctionValidator()
    deff("z = f(x, y)", "z = " + f_str)

    df_str = ODEdfValidator()
    deff("z = df(x, y)", "z = " + df_str)

    [x, y0, iter, h] = ODEdatapointsInput()

    // Modified Euler Method - 1st Derivative
    mprintf("Modified Euler Method (1st Derivative)\n")
    yME1 = zeros(1, iter + 1)
    yME1(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "h*f", "h^2/2 * df", "y_{n+1}")
    for i = 0:iter-1
        term1 = h * f(x(i+1), yME1(i+1))
        term2 = (h^2 / 2) * df(x(i+1), yME1(i+1))
        ynext = yME1(i+1) + term1 + term2
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yME1(i+1), term1, term2, ynext)
        yME1(i+2) = ynext
    end
endfunction

function dx2ModifiedEulerSolver()
    f_str = ODEfunctionValidator()
    deff("z = f(x, y)", "z = " + f_str)

    df_str = ODEdfValidator()
    deff("z = df(x, y)", "z = " + df_str)

    ddf_str = ODEddfValidator()
    deff("z = ddf(x, y)", "z = " + ddf_str)

    [x, y0, iter, h] = ODEdatapointsInput()

    // Modified Euler Method - 1st + 2nd Derivative
    mprintf("Modified Euler Method (1st + 2nd Derivative)\n")
    yME2 = zeros(1, iter + 1)
    yME2(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "h*f", "h^2/2 * df", "h^3/6 * ddf", "y_{n+1}")
    for i = 0:iter-1
        term1 = h * f(x(i+1), yME2(i+1))
        term2 = (h^2 / 2) * df(x(i+1), yME2(i+1))
        term3 = (h^3 / 6) * ddf(x(i+1), yME2(i+1))
        ynext = yME2(i+1) + term1 + term2 + term3
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), yME2(i+1), term1, term2, term3, ynext)
        yME2(i+2) = ynext
    end
endfunction

function [fp2, fp, fc, fn, fn2, h] = DDdatapointsInput()
    while %T
        fp2 = input("Input f(x_{i-2}): ") 
        fp = input("Input f(x_{i-1}): ") 
        fc = input("Input f(x_{i}): ") 
        fn = input("Input f(x_{i+1}): ") 
        fn2 = input("Input f(x_{i+2}): ") 

        h = input("Input equidistance between data points h: ")
        mprintf("f(x_{i-2}) = %.4f\n", fp2)
        mprintf("f(x_{i-1}) = %.4f\n", fp)
        mprintf("f(x_{i}) = %.4f\n", fc)
        mprintf("f(x_{i+1}) = %.4f\n", fn)
        mprintf("f(x_{i+2}) = %.4f\n", fn2)

        str = stripblanks(input("Are these y-values correct? (y/n): ", "string"))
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

function [dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DD()
    mprintf("Approximations for f(x_{i})\n")

    dxff = (fn - fc) / h
    mprintf("Forward Difference: %.4f\n", dxff)

    dxfb = (fc - fp) / h
    mprintf("Backward Difference: %.4f\n", dxfb)

    dxfc = (fn - fp) / (2*h)
    mprintf("Central Difference: %.4f\n", dxfc)

    dxfs = (fn - (2*fc) + fp) / (h^2)
    mprintf("Second Derivative: %.4f\n", dxfs)

    dxf3f = ((-3*fc) + (4*fn) - fn2) / (2*h)
    mprintf("Three-Point Forward Difference: %.4f\n", dxf3f)

    dxf3b = ((3*fc) - (4*fp) + fp2) / (2*h)
    mprintf("Three-Point Backward Difference: %.4f", dxf3b)
endfunction 

function [dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DDsolver()
    [fp2, fp, fc, fn, fn2, h] = DDdatapointsInput()
    [dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DD()

    mprintf("\nMessage to User:\nPress 1 to try other data points\nPress 2 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T
        while (str ~= "1" & str ~= "2")
            mprintf("\nInput not recognized... Try again\nMessage to User:\nPress 1 to try other data points\nPress 2 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then 
            [fp2, fp, fc, fn, fn2, h] = DDdatapointsInput()
            [dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DD()

        else 
            mprintf("Goodbye!\nType DDsolver() to call us again.\n")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to try other data points\nPress 2 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

// Command Interface Output
mprintf("For Root Finding Methods, Type and Enter:\n")
mprintf("x = Bisolver()\n")
mprintf("x = Secantsolver()\n")
mprintf("x = Falsisolver()\n")
mprintf("x = Newtonsolver()\n")
mprintf("x = FPIsolver()\n")

mprintf("\nFor Matrix Numerical Algebra Methods:\n")
mprintf("[L, U] = LUsolver()\n")
mprintf("vx = GaussSolver()\n")

mprintf("\nFor Polynomial Interpolation Methods:\n")
mprintf("[y_new, P] = Lagsolver()\n")
mprintf("[f, P, y_new] = NDDsolver()\n")
mprintf("[f, P, y_new] = NFDsolver()\n")
mprintf("[f, P, y_new] = NBDsolver()\n")

mprintf("\nFor Spline Interpolation Methods:\n")
mprintf("lspline = linearIntsolver()\n")
mprintf("qspline = quadIntsolver()\n")
mprintf("cspline = cubicIntsolver()\n")

mprintf("\nFor Numerical Differentiation:\n")
mprintf("[dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DDsolver()\n")
mprintf("[dy_dx, d2y_dx2, d3y_dx3] = dxNFDsolver()\n")
mprintf("[dy_dx, d2y_dx2, d3y_dx3] = dxNBDsolver()\n")

mprintf("\nFor Numerical Integration:\n")
mprintf("[BT, BS13, BS38, CT, CS13, CS38] = Integralsolver()\n")

mprintf("\nNumerical ODE:\n")
mprintf("ODEsolver()\n")
mprintf("dxModifiedEulerSolver()\n")
mprintf("dx2ModifiedEulerSolver()")
