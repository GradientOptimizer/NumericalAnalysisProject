clear 
clc 

function f_str = ODEfunctionValidator()
    while %T
        // User input
        // input("message displayed to user", "datatype")
        f_str = input("Enter your function in terms of x and y: ", "string")
        try // tests for errors 
            // deff() takes two strings and builds a callable math function
            // deff("variableName = functionName(x)", "variableName = mathematicalExpression")
            deff("z = f(x, y)", "z = " + f_str)  // data is saved outside of try scope
            f(1, 1)
            break
        catch // if there is an error catch catches the error
            mprintf("Invalid function! Please try again.\n")
        end
    end
endfunction

f_str = ODEfunctionValidator()
deff("z = f(x, y)", "z = " + f_str)

h = 0.25
N = 17
x = [
    0,
    0.25,
    0.50,
    0.75,
    1.00,
    1.25,
    1.50,
    1.75,
    2.00,
    2.25,
    2.50,
    2.75,
    3.00,
    3.25,
    3.50,
    3.75,
    4.00,
    ]

y = zeros(1, N)
y(1) = 2 

// Euler's Method
mprintf("%-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "delta y = k1","y_{n+1}")
i = 0 
while (i < N)
    k1 = h * f(x(i+1), y(i+1))
    ynext = y(i+1) + k1
    mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, ynext)
    y(i+2) = ynext
    i = i + 1
end 

mprintf("Next Method\n\n")

// Heun's Method
mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "delta y", "y_{n+1}")
i = 0 
while (i < N)
    k1 = h * f(x(i+1), y(i+1))
    k2 = h * f(x(i+1) + h, y(i+1) + k1)
    delta = (k1+k2)/2 
    ynext = y(i+1) + delta
    mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, delta, ynext)
    y(i+2) = ynext
    i = i + 1
end 

mprintf("Next Method\n\n")

// 3rd-order Runge-Kutta 
mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "delta y", "y_{n+1}")
i = 0 
while (i < N)
    k1 = h * f(x(i+1), y(i+1))
    k2 = h * f(x(i+1) + h/3, y(i+1) + k1/3)
    k3 = h * f(x(i+1) + (2/3)*h, y(i+1) + (2/3)*k2)
    delta = (k1 + 3*k3)/4 
    ynext = y(i+1) + delta
    mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, k3, delta, ynext)
    y(i+2) = ynext
    i = i + 1
end 


mprintf("Next Method\n\n")

// 4th-order Runge-Kutta 
mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "k4", "delta y", "y_{n+1}")
i = 0 
while (i < N)
    k1 = h * f(x(i+1), y(i+1))
    k2 = h * f(x(i+1) + h/2, y(i+1) + k1/2)
    k3 = h * f(x(i+1) + h/2, y(i+1) + k2/2)
    k4 = h * f(x(i+1) + h, y(i+1) + k3)
    delta = (k1 + 2*k2 + 2*k3 + k4)/6 
    ynext = y(i+1) + delta
    mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, k3, k4, delta, ynext)
    y(i+2) = ynext
    i = i + 1
end 

// Take 2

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


function [x, y0, iter, h] = ODEdatapointsInput()
    mprintf("Input number of iterations (iter): ")
    iter = input("")

    while (iter <= 0 | iter ~= int(iter))
        mprintf("iter must be a positive integer!\n")
        mprintf("Input number of iterations (iter): ")
        iter = input("")
    end

    while %T
        mprintf("Input first x-datapoint x1: ")
        x1 = input("")

        mprintf("Input step size h: ")
        h = input("")

        x = zeros(1, iter)
        x(1) = x1
        for i = 2:iter
            x(i) = x(i-1) + h
        end

        mprintf("x-values of your datapoints: ")
        disp(x)

        mprintf("Input initial condition y0 = y(1): ")
        y0 = input("")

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


function y = EulersMethod(x, y0, iter, h)
    y = zeros(1, iter + 1)
    y(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "delta y = k1", "y_{n+1}")
    for i = 0:iter-1
        k1 = h * f(x(i+1), y(i+1))
        ynext = y(i+1) + k1
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, ynext)
        y(i+2) = ynext
    end
endfunction


function y = HeunsMethod(x, y0, iter, h)
    y = zeros(1, iter + 1)
    y(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1 = h * f(x(i+1), y(i+1))
        k2 = h * f(x(i+1) + h, y(i+1) + k1)
        delta = (k1 + k2) / 2
        ynext = y(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, delta, ynext)
        y(i+2) = ynext
    end
endfunction


function y = RK3Method(x, y0, iter, h)
    y = zeros(1, iter + 1)
    y(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1 = h * f(x(i+1), y(i+1))
        k2 = h * f(x(i+1) + h/3, y(i+1) + k1/3)
        k3 = h * f(x(i+1) + (2/3)*h, y(i+1) + (2/3)*k2)
        delta = (k1 + 3*k3) / 4
        ynext = y(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, k3, delta, ynext)
        y(i+2) = ynext
    end
endfunction


function y = RK4Method(x, y0, iter, h)
    y = zeros(1, iter + 1)
    y(1) = y0
    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "x", "y", "k1", "k2", "k3", "k4", "delta y", "y_{n+1}")
    for i = 0:iter-1
        k1 = h * f(x(i+1), y(i+1))
        k2 = h * f(x(i+1) + h/2, y(i+1) + k1/2)
        k3 = h * f(x(i+1) + h/2, y(i+1) + k2/2)
        k4 = h * f(x(i+1) + h, y(i+1) + k3)
        delta = (k1 + 2*k2 + 2*k3 + k4) / 6
        ynext = y(i+1) + delta
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", i, x(i+1), y(i+1), k1, k2, k3, k4, delta, ynext)
        y(i+2) = ynext
    end
endfunction


function [yE, yH, yRK3, yRK4] = ODEsolver()
    f_str = ODEfunctionValidator()
    deff("z = f(x, y)", "z = " + f_str)

    [x, y0, iter, h] = ODEdatapointsInput()

    mprintf("\ Euler's Method\n")
    yE = EulersMethod(x, y0, iter, h)

    mprintf("\ Heun's Method\n")
    yH = HeunsMethod(x, y0, iter, h)

    mprintf("\ 3rd-Order Runge-Kutta\n")
    yRK3 = RK3Method(x, y0, iter, h)

    mprintf("\ 4th-Order Runge-Kutta\n")
    yRK4 = RK4Method(x, y0, iter, h)
endfunction

//almost there but the methods logic need to be INSIDE the solver function while keeping datapointinputs() and function validator separate

// Take 3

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

function [x, y0, iter, h] = ODEdatapointsInput()
    mprintf("Input number of iterations (iter): ")
    iter = input("")

    while (iter <= 0 | iter ~= int(iter))
        mprintf("iter must be a positive integer!\n")
        mprintf("Input number of iterations (iter): ")
        iter = input("")
    end

    while %T
        mprintf("Input first x-datapoint x1: ")
        x1 = input("")

        mprintf("Input step size h: ")
        h = input("")

        x = zeros(1, iter)
        x(1) = x1
        for i = 2:iter
            x(i) = x(i-1) + h
        end

        mprintf("x-values of your datapoints: ")
        disp(x)

        mprintf("Input initial condition y0 = y(1): ")
        y0 = input("")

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

function [yE, yH, yRK3, yRK4] = ODEsolver()
    f_str = ODEfunctionValidator()
    deff("z = f(x, y)", "z = " + f_str)

    [x, y0, iter, h] = ODEdatapointsInput()

    // Euler Method
    mprintf("Euler Method\n")
    yE = zeros(1, iter + 1)
    yE(1) = y0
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
    yH(1) = y0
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
    yRK3(1) = y0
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
    yRK4(1) = y0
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
