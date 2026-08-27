//clear 
//clc 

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

//cspline = cubicIntsolver()
