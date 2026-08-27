clear 
clc 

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

f_str = functionValidator()
deff("y = f(x)", "y = " + f_str)

[x, y, n, h] = simpdatapointsInput()

subint = n-1 
h_basic = (x(n) - x(1)) / 3  

// in scilab log() computes natural logarithm by default
z = (x(1)+x(n)) / 2
fx =  (exp(sqrt(z)) + log(z+2)^2 + z^(3/2)) / (1 + z^3) 

// Basic Trapezoidal 
BT = ((x(n) - x(1)) / 2) * (y(1) + y(n))

// Basic Simpson's 1/3 
BS13 = ((x(n) - x(1)) / 6) * (y(1) + 4*fx + y(n))

// Basic Simpson's 3/8
second = x(1) + h_basic 
third = x(1) + 2*h_basic
second = (exp(sqrt(second)) + log(second+2)^2 + second^(3/2)) / (1 + second^3) 
third = (exp(sqrt(third)) + log(third+2)^2 + third^(3/2)) / (1 + third^3)

BS38 = (3*h_basic / 8) * (y(1) + 3*second + 3*third + y(n))

disp(BT)
disp(BS13)
disp(BS38)

// Composite Trapezoidal
summ = 0
for i = 2:n-1 
    summ = summ + y(i)
end 
CT = (h/2) * (y(1) + 2*summ + y(n))

// Composite Simpson's 1/3
summ = 0
for i = 2:n-1
    // we swapped the coefficient pattern since scilab index starts at 1
    if modulo(i, 2) == 0  // even -> coefficient is 4
        summ = summ + 4*y(i) 
    else  // modulo(i, 2) ~= 0 odd -> coefficient is 2
        summ = summ + 2*y(i)
    end 
end 
CS13 = (h/3) * (y(1) + summ + y(n))

// Composite Simpson's 3/8
summ = 0
for i = 2:n-1 
    // modulo(i-1, 3) == 0 is True for i-1 = 3, 6, 9,...
    if modulo(i-1, 3) == 0 then  // divisible by 3 -> coefficient is 2 
        summ = summ + 2*y(i)
    else  // modulo(i, 3) ~= 0 -> not divisible by 3 -> coefficient is 3
        summ = summ + 3*y(i)
    end 
end 
CS38 = (3*h/8) * (y(1) + summ + y(n))

disp(CT)
disp(CS13)
disp(CS38)

// Take 2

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
