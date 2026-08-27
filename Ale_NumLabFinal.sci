clear 
clc 

function f_val = f(x)
    f_val = x^3 - x - 2
endfunction

function BisectionMethod()
    // --- Predefined variables ---
    a   = 1       // left endpoint
    b   = 2       // right endpoint
    eps = 1e-6    // tolerance
    N   = 100     // max iterations
    // ----------------------------

    i = 0

    // Validate that f(a) and f(b) have opposite signs
    if (f(a)*f(b) >= 0) then
        mprintf("f(a) = %f and f(b) = %f\n", f(a), f(b))
        mprintf("f(a) and f(b) must have opposite signs! Check your interval.\n")
        return
    end

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", ...
            "i", "a", "b", "c", "|f(c)|", "|b-a|", "f(a)", "f(b)", "f(a)*f(b)", "f(c)")

    while (i < N)
        c = (a + b) / 2

        if (abs(b - a) < eps | abs(f(c)) < eps) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", ...
                    i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            break

        elseif (f(a)*f(c) < 0) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", ...
                    i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            b = c

        elseif (f(b)*f(c) < 0) then
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", ...
                    i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            a = c

        else
            mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", ...
                    i, a, b, c, abs(f(c)), abs(b-a), f(a), f(b), f(a)*f(b), f(c))
            mprintf("f(a)*f(c) and f(b)*f(c) are both >= 0. Early termination.\n")
            break
        end

        i = i + 1
    end

    mprintf("x is approximately %.8f\n", c)
endfunction

mprintf("Call BisectionMethod()\n")
mprintf("BISECTION METHOD EXAMPLE\n")
mprintf("Find the root of f(x) = x^3 - x - 2\n")
mprintf("  Interval  : [a, b] = [1, 2]\n")
mprintf("  Tolerance : eps    = 0.000001\n")
mprintf("  Max Iter  : N      = 100\n")
mprintf("  Exact Solution x = 1.52138\n")

function SecantMethod()
    a   = 1
    b   = 2
    eps = 1e-6
    N   = 100

    i = 0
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
    mprintf("x is approximately %.8f\n", c)
endfunction

mprintf("\nCall SecantMethod()\n")
mprintf("SECANT METHOD EXAMPLE\n")
mprintf("Find the root of f(x) = x^3 - x - 2\n")
mprintf("  Interval  : [a, b] = [1, 2]\n")
mprintf("  Tolerance : eps    = 0.000001\n")
mprintf("  Max Iter  : N      = 100\n")
mprintf("  Exact Solution x = 1.52138\n")

function FalsePositionMethod()
    a   = 1
    b   = 2
    eps = 1e-6
    N   = 100

    i = 0

    if (f(a)*f(b) >= 0) then
        mprintf("f(a) and f(b) must have opposite signs! Check your interval.\n")
        return
    end

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "c", "|f(c)|", "|b-a|", "f(a)", "f(b)", "f(a)*f(b)", "f(c)")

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
            mprintf("Early termination.\n")
            break
        end

        i = i + 1
    end
    mprintf("x is approximately %.8f\n", c)
endfunction

mprintf("\nCall FalsePositionMethod()\n")
mprintf("FALSE POSITION METHOD EXAMPLE\n")
mprintf("Find the root of f(x) = x^3 - x - 2\n")
mprintf("  Interval  : [a, b] = [1, 2]\n")
mprintf("  Tolerance : eps    = 0.000001\n")
mprintf("  Max Iter  : N      = 100\n")
mprintf("  Exact Solution x = 1.52138\n")

function NewtonMethod()
    a   = 1
    eps = 1e-6
    N   = 100

    i = 0
    h = 1e-15

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "a", "b", "|f(b)|", "|b-a|", "f(a)", "f(b)", "dxf(a)")

    while (i < N)
        dxf = (f(a+h) - f(a))/h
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
endfunction

mprintf("\nCall NewtonMethod()\n")
mprintf("NEWTON METHOD EXAMPLE\n")
mprintf("Find the root of f(x) = x^3 - x - 2\n")
mprintf("  Initial Guess : a   = 1\n")
mprintf("  Tolerance     : eps = 0.000001\n")
mprintf("  Max Iter      : N   = 100\n")
mprintf("  Exact Solution x = 1.52138\n")

function h_val = h(x)
    h_val = (x + 2)^(1/3)
endfunction

function FixedPointMethod()
    a   = 1
    eps = 1e-6
    N   = 100

    i = 0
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
endfunction

mprintf("\nCall FixedPointMethod()\n")
mprintf("FIXED POINT ITERATION EXAMPLE\n")
mprintf("Find the root of f(x) = x^3 - x - 2\n")
mprintf("  Iteration Func: g(x) = (x+2)^(1/3)\n")
mprintf("  Initial Guess : a   = 1\n")
mprintf("  Tolerance     : eps = 0.000001\n")
mprintf("  Max Iter      : N   = 100\n")
mprintf("  Exact Solution x = 1.52138\n\n")

function GaussJacobiMethod()
    n = 3
    A = [4,  1, -1; ...
         2,  7,  1; ...
         1, -3, 12]
    B = [3;  19;  31]

    vx = zeros(n, 1)

    header = msprintf("%-20s", "index")
    i = 1
    while (i <= n)
        header = header + msprintf("%-20s", "x" + string(i))
        i = i + 1
    end
    mprintf("%s\n", header)

    index = 0
    output = msprintf("%-20.8g", index)
    i = 1
    while (i <= n)
        output = output + msprintf("%-20.8g", vx(i, 1))
        i = i + 1
    end
    mprintf("%s\n", output)

    index = index + 1
    while (index <= 20)
        output = msprintf("%-20.8g", index)
        vx_previous = vx
        i = 1
        while (i <= n)
            summation = 0
            k = 1
            while (k <= n)
                if (k ~= i) then
                    summation = summation + A(i, k) * vx_previous(k, 1)
                end
                k = k + 1
            end
            vx(i, 1) = (B(i, 1) - summation) / A(i, i)
            output = output + msprintf("%-20.8g", vx(i, 1))
            i = i + 1
        end
        mprintf("%s\n", output)
        index = index + 1
    end
endfunction

mprintf("Call GaussJacobiMethod()\n")
mprintf("JACOBI METHOD EXAMPLE\n")
mprintf("Solve the linear system Ax = B\n")
mprintf("  A = [4, 1, -1; 2, 7, 1; 1, -3, 12]\n")
mprintf("  B = [3; 19; 31]\n")
mprintf("  Iterations : 20\n")
mprintf("  Exact Solution x1 = 1, x2 = 2, x3 = 3\n\n")

function GaussSeidelMethod()
    n = 3
    A = [4,  1, -1; 
         2,  7,  1; 
         1, -3, 12]
    B = [3;  19;  31]

    vx = zeros(n, 1)

    header = msprintf("%-20s", "index")
    i = 1
    while (i <= n)
        header = header + msprintf("%-20s", "x" + string(i))
        i = i + 1
    end
    mprintf("%s\n", header)

    index = 0
    output = msprintf("%-20.8g", index)
    i = 1
    while (i <= n)
        output = output + msprintf("%-20.8g", vx(i, 1))
        i = i + 1
    end
    mprintf("%s\n", output)

    index = index + 1
    while (index <= 20)
        output = msprintf("%-20.8g", index)
        i = 1
        while (i <= n)
            summation = 0
            k = 1
            while (k <= n)
                if (k ~= i) then
                    summation = summation + A(i, k) * vx(k, 1)
                end
                k = k + 1
            end
            vx(i, 1) = (B(i, 1) - summation) / A(i, i)
            output = output + msprintf("%-20.8g", vx(i, 1))
            i = i + 1
        end
        mprintf("%s\n", output)
        index = index + 1
    end
endfunction

mprintf("Call GaussSeidelMethod()\n")
mprintf("GAUSS-SEIDEL METHOD EXAMPLE\n")
mprintf("4x1 +  x2 -  x3 = 3\n2x1 + 7x2 +  x3 = 19\n x1 - 3x2 + 12x3 = 31\n")
mprintf("Solve the linear system Ax = B\n")
mprintf("  A = [4, 1, -1; 2, 7, 1; 1, -3, 12]\n")
mprintf("  B = [3; 19; 31]\n")
mprintf("  Iterations : 20\n")
mprintf("  Exact Solution x1 = 1, x2 = 2, x3 = 3\n\n")

function LagrangeInterpolation()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    x_new = 2.5

    y_new = 0
    i = 1
    while (i <= n)
        L = 1
        j = 1
        while (j <= n)
            if (j ~= i) then
                L = L * ( (x_new - x(j)) / (x(i) - x(j)) )
            end
            j = j + 1
        end
        y_new = y_new + y(i) * L
        i = i + 1
    end
    mprintf("Approximated data point (x, y) = (%.4f, %.4f)\n", x_new, y_new)
endfunction

mprintf("Call LagrangeInterpolation()\n")
mprintf("LAGRANGE INTERPOLATION EXAMPLE\n")
mprintf("Find the approximated y given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2\n")
mprintf("  Exact Solution y = 6.2500\n\n")

function NewtonDividedDifference()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    j = 2
    while (j <= n)
        i = j
        while (i <= n)
            f(i, j) = (f(i, j-1) - f(i-1, j-1)) / (x(i) - x(i-j+1))
            i = i + 1
        end
        j = j + 1
    end

    y_new = f(1, 1)
    j = 2
    while (j <= n)
        S = 1
        i = 1
        while (i <= j-1)
            S = S * (x_new - x(j-i))
            i = i + 1
        end
        y_new = y_new + (f(j, j) * S)
        j = j + 1
    end

    mprintf("Approximated y = %.4f", y_new)
endfunction

mprintf("Call NewtonDividedDifference()\n")
mprintf("NEWTON DIVIDED DIFFERENCE EXAMPLE\n")
mprintf("Find the approximated y given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2\n")
mprintf("  Exact Solution y = 6.2500\n\n")

function NewtonForwardDifference()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    j = 2
    while (j <= n)
        i = j
        while (i <= n)
            f(i, j) = (f(i, j-1) - f(i-1, j-1))
            i = i + 1
        end
        j = j + 1
    end

    s = (x_new - x(1)) / h
    y_new = f(1, 1) + (f(2, 2) * s)

    j = 3
    while (j <= n)
        Sum = s
        i = 2
        while (i <= j-1)
            Sum = Sum * (s - (j-i))
            i = i + 1
        end

        fact = 1
        k = 2
        while (k <= j-1)
            fact = k * fact
            k = k + 1
        end

        y_new = y_new + ((f(j, j) * Sum) / fact)
        j = j + 1
    end

    mprintf("Approximated y = %.4f", y_new)
endfunction

mprintf("Call NewtonForwardDifference()\n")
mprintf("NEWTON FORWARD DIFFERENCE EXAMPLE\n")
mprintf("Find the approximated y given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact Solution y = 6.2500\n\n")

function NewtonBackwardDifference()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    m = n - 1
    j = 2
    while (j <= n)
        i = m
        while (i >= 1)
            f(i, j) = (f(i+1, j-1) - f(i, j-1))
            i = i - 1
        end
        j = j + 1
        m = m - 1
    end

    s = (x_new - x(n)) / h
    y_new = f(n, 1) + (f(n-1, 2) * s)

    m = n - 2
    j = 3
    while (j <= n)
        Sum = s
        r = 2
        while (r <= j-1)
            Sum = Sum * (s + (j-r))
            r = r + 1
        end

        fact = 1
        k = 2
        while (k <= j-1)
            fact = k * fact
            k = k + 1
        end

        y_new = y_new + ((f(m, j) * Sum) / fact)
        j = j + 1
        m = m - 1
    end

    mprintf("Approximated y = %.4f", y_new)
endfunction

mprintf("Call NewtonBackwardDifference()\n")
mprintf("NEWTON BACKWARD DIFFERENCE EXAMPLE\n")
mprintf("Find the approximated y given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact Solution y = 6.2500\n\n")

function CubicSpline()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    x_new = 2.5

    // Step 1: compute h
    h = zeros(n-1, 1)
    i = 1
    while (i <= n-1)
        h(i) = x(i+1) - x(i)
        i = i + 1
    end

    // Step 2: Thomas algorithm arrays (natural spline: c(1)=c(n)=0)
    alpha = zeros(n, 1)
    beta  = zeros(n, 1)
    theta = zeros(n, 1)
    delta = zeros(n, 1)

    i = 2
    while (i <= n-1)
        alpha(i) = h(i-1)
        beta(i)  = 2 * (h(i-1) + h(i))
        theta(i) = h(i)
        delta(i) = 3 * ((y(i+1) - y(i))/h(i) - (y(i) - y(i-1))/h(i-1))
        i = i + 1
    end

    // Step 3: Forward substitution
    theta(2) = theta(2) / beta(2)
    delta(2) = delta(2) / beta(2)

    i = 3
    while (i <= n-1)
        denom    = beta(i) - alpha(i) * theta(i-1)
        theta(i) = theta(i) / denom
        delta(i) = (delta(i) - alpha(i) * delta(i-1)) / denom
        i = i + 1
    end

    // Step 4: Backward substitution
    c = zeros(n, 1)
    i = n-1
    while (i >= 2)
        c(i) = delta(i) - theta(i) * c(i+1)
        i = i - 1
    end

    // Step 5: compute b and d
    b = zeros(n-1, 1)
    d = zeros(n-1, 1)
    i = 1
    while (i <= n-1)
        b(i) = (y(i+1) - y(i))/h(i) - h(i)*(2*c(i) + c(i+1))/3
        d(i) = (c(i+1) - c(i)) / (3*h(i))
        i = i + 1
    end

    // Step 6: find interval and evaluate
    i = 1
    while (i <= n-1)
        if (x(i) <= x_new & x_new <= x(i+1)) then
            result = y(i) + b(i)*(x_new-x(i)) + c(i)*(x_new-x(i))^2 + d(i)*(x_new-x(i))^3
        end
        i = i + 1
    end

    mprintf("Approximated y = %.4f", result)
endfunction

mprintf("Call CubicSpline()\n")
mprintf("CUBIC SPLINE INTERPOLATION EXAMPLE\n")
mprintf("Find the approximated y given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2\n")
mprintf("  Natural Spline: c(1) = c(n) = 0\n")
mprintf("  Approximated Solution y = 6.2000\n\n")

function NumericalDifferentiation()
    h      = 1
    f_i    = 4   // f(x_i)   = f(2) = 4
    f_prev = 1   // f(x_i-1) = f(1) = 1
    f_next = 9   // f(x_i+1) = f(3) = 9
    f_prev2 = 0  // f(x_i-2) = f(0) = 0
    f_next2 = 16 // f(x_i+2) = f(4) = 16

    dxff  = (f_next - f_i) / h
    dxfb  = (f_i - f_prev) / h
    dxfc  = (f_next - f_prev) / (2*h)
    dxfs  = (f_next - (2*f_i) + f_prev) / (h^2)
    dxf3f = ((-3*f_i) + (4*f_next) - f_next2) / (2*h)
    dxf3b = ((3*f_i) - (4*f_prev) + f_prev2) / (2*h)

    mprintf("Forward Difference            = %.4f\n", dxff)
    mprintf("Backward Difference           = %.4f\n", dxfb)
    mprintf("Central Difference            = %.4f\n", dxfc)
    mprintf("Second Derivative             = %.4f\n", dxfs)
    mprintf("Three-Point Forward Difference = %.4f\n", dxf3f)
    mprintf("Three-Point Backward Difference = %.4f\n", dxf3b)
endfunction

mprintf("Call NumericalDifferentiation()\n")
mprintf("Approximate derivatives at x_i = 2\n")
mprintf("  From f(x) = x^2, f(x) = 2x\n")
mprintf("  h       = 1\n")
mprintf("  f(x_i)   = 4\n")
mprintf("  f(x_i-1) = 1\n")
mprintf("  f(x_i+1) = 9\n")
mprintf("  f(x_i-2) = 0\n")
mprintf("  f(x_i+2) = 16\n")
mprintf("  Exact Solution f(2) = 4.0000\n\n")

function ForwardDifferenceDifferentiationdx()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    j = 2
    while (j <= n)
        i = j
        while (i <= n)
            f(i, j) = (f(i, j-1) - f(i-1, j-1))
            i = i + 1
        end
        j = j + 1
    end

    s = (x_new - x(1)) / h

    deriv_s = 0
    fact = 1
    k = 1
    while (k <= n-1)
        fact = k * fact
        ds_sum = 0
        j = 1
        while (j <= k)
            prod = 1
            i = 1
            while (i <= k)
                if (i ~= j) then
                    prod = prod * (s - (i-1))
                end
                i = i + 1
            end
            ds_sum = ds_sum + prod
            j = j + 1
        end
        deriv_s = deriv_s + ((f(k+1, k+1) * ds_sum) / fact)
        k = k + 1
    end
    deriv_x = deriv_s / h

    mprintf("Approximated dy/dx = %.4f", deriv_x)
endfunction

mprintf("Call ForwardDifferenceDifferentiationdx()\n")
mprintf("NEWTON FORWARD DIFFERENCE DIFFERENTIATION EXAMPLE\n")
mprintf("Find approximated dy/dx given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 2x\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact dy/dx = 5.0000\n\n")

function ForwardDifferenceDifferentiationdx2()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    j = 2
    while (j <= n)
        i = j
        while (i <= n)
            f(i, j) = (f(i, j-1) - f(i-1, j-1))
            i = i + 1
        end
        j = j + 1
    end

    s = (x_new - x(1)) / h

    deriv2_s = f(3, 3)
    fact = 2
    k = 3
    while (k <= n-1)
        fact = k * fact
        ds2_sum = 0
        j = 1
        while (j <= k)
            i = 1
            while (i <= k)
                if (i ~= j) then
                    prod = 1
                    l = 1
                    while (l <= k)
                        if (l ~= i & l ~= j) then
                            prod = prod * (s - (l-1))
                        end
                        l = l + 1
                    end
                    ds2_sum = ds2_sum + prod
                end
                i = i + 1
            end
            j = j + 1
        end
        deriv2_s = deriv2_s + ((f(k+1, k+1) * ds2_sum) / fact)
        k = k + 1
    end
    deriv2_x = deriv2_s / h^2

    mprintf("Approximated d2y/dx2 = %.4f", deriv2_x)
endfunction

mprintf("Call ForwardDifferenceDifferentiationdx2()\n")
mprintf("NEWTON FORWARD DIFFERENCE DIFFERENTIATION dx2 EXAMPLE\n")
mprintf("Find approximated d2y/dx2 given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 2\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact d2y/dx2 = 2.0000\n\n")

function ForwardDifferenceDifferentiationdx3()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    j = 2
    while (j <= n)
        i = j
        while (i <= n)
            f(i, j) = (f(i, j-1) - f(i-1, j-1))
            i = i + 1
        end
        j = j + 1
    end

    s = (x_new - x(1)) / h

    deriv3_s = f(4, 4)
    fact = 6
    k = 4
    while (k <= n-1)
        fact = k * fact
        ds3_sum = 0
        j = 1
        while (j <= k)
            i = 1
            while (i <= k)
                if (i ~= j) then
                    l = 1
                    while (l <= k)
                        if (l ~= i & l ~= j) then
                            prod = 1
                            m = 1
                            while (m <= k)
                                if (m ~= i & m ~= j & m ~= l) then
                                    prod = prod * (s - (m-1))
                                end
                                m = m + 1
                            end
                            ds3_sum = ds3_sum + prod
                        end
                        l = l + 1
                    end
                end
                i = i + 1
            end
            j = j + 1
        end
        deriv3_s = deriv3_s + ((f(k+1, k+1) * ds3_sum) / fact)
        k = k + 1
    end
    deriv3_x = deriv3_s / h^3

    mprintf("Approximated d3y/dx3 = %.4f", deriv3_x)
endfunction

mprintf("Call ForwardDifferenceDifferentiationdx3()\n")
mprintf("NEWTON FORWARD DIFFERENCE DIFFERENTIATION dx3 EXAMPLE\n")
mprintf("Find approximated d3y/dx3 given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 0\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact d3y/dx3 = 0.0000\n\n")

function BackwardDifferenceDifferentiation()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    m = n - 1
    j = 2
    while (j <= n)
        i = m
        while (i >= 1)
            f(i, j) = (f(i+1, j-1) - f(i, j-1))
            i = i - 1
        end
        j = j + 1
        m = m - 1
    end

    s = (x_new - x(n)) / h

    deriv_s = 0
    fact = 1
    k = 1
    while (k <= n-1)
        fact = k * fact
        ds_sum = 0
        j = 1
        while (j <= k)
            prod = 1
            i = 1
            while (i <= k)
                if (i ~= j) then
                    prod = prod * (s + (i-1))
                end
                i = i + 1
            end
            ds_sum = ds_sum + prod
            j = j + 1
        end
        deriv_s = deriv_s + ((f(n-k, k+1) * ds_sum) / fact)
        k = k + 1
    end
    deriv_x = deriv_s / h

    mprintf("Approximated dy/dx = %.4f", deriv_x)
endfunction

function BackwardDifferenceDifferentiationdx2()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    m = n - 1
    j = 2
    while (j <= n)
        i = m
        while (i >= 1)
            f(i, j) = (f(i+1, j-1) - f(i, j-1))
            i = i - 1
        end
        j = j + 1
        m = m - 1
    end

    s = (x_new - x(n)) / h

    deriv2_s = f(n-2, 3)
    fact = 2
    k = 3
    while (k <= n-1)
        fact = k * fact
        ds2_sum = 0
        j = 1
        while (j <= k)
            i = 1
            while (i <= k)
                if (i ~= j) then
                    prod = 1
                    l = 1
                    while (l <= k)
                        if (l ~= i & l ~= j) then
                            prod = prod * (s + (l-1))
                        end
                        l = l + 1
                    end
                    ds2_sum = ds2_sum + prod
                end
                i = i + 1
            end
            j = j + 1
        end
        deriv2_s = deriv2_s + ((f(n-k, k+1) * ds2_sum) / fact)
        k = k + 1
    end
    deriv2_x = deriv2_s / h^2

    mprintf("Approximated d2y/dx2 = %.4f", deriv2_x)
endfunction

function BackwardDifferenceDifferentiationdx3()
    n = 4
    x = [1; 2; 3; 4]
    y = [1; 4; 9; 16]
    h = 1
    x_new = 2.5

    f = zeros(n, n)
    f(:, 1) = y(:)

    m = n - 1
    j = 2
    while (j <= n)
        i = m
        while (i >= 1)
            f(i, j) = (f(i+1, j-1) - f(i, j-1))
            i = i - 1
        end
        j = j + 1
        m = m - 1
    end

    s = (x_new - x(n)) / h

    deriv3_s = f(n-3, 4)
    fact = 6
    k = 4
    while (k <= n-1)
        fact = k * fact
        ds3_sum = 0
        j = 1
        while (j <= k)
            i = 1
            while (i <= k)
                if (i ~= j) then
                    l = 1
                    while (l <= k)
                        if (l ~= i & l ~= j) then
                            prod = 1
                            mm = 1
                            while (mm <= k)
                                if (mm ~= i & mm ~= j & mm ~= l) then
                                    prod = prod * (s + (mm-1))
                                end
                                mm = mm + 1
                            end
                            ds3_sum = ds3_sum + prod
                        end
                        l = l + 1
                    end
                end
                i = i + 1
            end
            j = j + 1
        end
        deriv3_s = deriv3_s + ((f(n-k, k+1) * ds3_sum) / fact)
        k = k + 1
    end
    deriv3_x = deriv3_s / h^3

    mprintf("Approximated d3y/dx3 = %.4f", deriv3_x)
endfunction

mprintf("Call BackwardDifferenceDifferentiation()\n")
mprintf("NEWTON BACKWARD DIFFERENCE DIFFERENTIATION EXAMPLE\n")
mprintf("Find approximated dy/dx given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 2x\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact dy/dx = 5.0000\n\n")

mprintf("\nCall BackwardDifferenceDifferentiationdx2()\n")
mprintf("NEWTON BACKWARD DIFFERENCE DIFFERENTIATION dx2 EXAMPLE\n")
mprintf("Find approximated d2y/dx2 given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 2\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact d2y/dx2 = 2.0000\n\n")

mprintf("\nCall BackwardDifferenceDifferentiationdx3()\n")
mprintf("NEWTON BACKWARD DIFFERENCE DIFFERENTIATION dx3 EXAMPLE\n")
mprintf("Find approximated d3y/dx3 given x_new = 2.5\n")
mprintf("  Data Points: (1,1) (2,4) (3,9) (4,16)\n")
mprintf("  From f(x) = x^2, f(x) = 0\n")
mprintf("  Step size h = 1\n")
mprintf("  Exact d3y/dx3 = 0.0000\n\n")

function BasicTrapezoidal()
    n = 2
    x = [0; 1]
    y = [0; 1]

    BT = ((x(n) - x(1)) / 2) * (y(1) + y(n))

    mprintf("Approximated Integral = %.6f", BT)
endfunction

function BasicSimpson13()
    n = 3
    x = [0; 0.5; 1]
    y = [0; 0.25; 1]

    z = (x(1) + x(n)) / 2
    BS13 = ((x(n) - x(1)) / 6) * (y(1) + 4*y(2) + y(n))

    mprintf("Approximated Integral = %.6f", BS13)
endfunction

function BasicSimpson38()
    n = 4
    x = [0; 1/3; 2/3; 1]
    y = [0; 1/9; 4/9; 1]
    h_basic = (x(n) - x(1)) / 3

    second = y(2)
    third  = y(3)
    BS38 = (3*h_basic / 8) * (y(1) + 3*second + 3*third + y(n))

    mprintf("Approximated Integral = %.6f", BS38)
endfunction

function CompositeTrapezoidal()
    n = 5
    x = [0; 0.25; 0.5; 0.75; 1]
    y = [0; 0.0625; 0.25; 0.5625; 1]
    h = (x(n) - x(1)) / (n-1)

    summ = 0
    i = 2
    while (i <= n-1)
        summ = summ + y(i)
        i = i + 1
    end
    CT = (h/2) * (y(1) + 2*summ + y(n))

    mprintf("Approximated Integral = %.6f", CT)
endfunction

function CompositeSimpson13()
    n = 5
    x = [0; 0.25; 0.5; 0.75; 1]
    y = [0; 0.0625; 0.25; 0.5625; 1]
    h = (x(n) - x(1)) / (n-1)

    summ = 0
    i = 2
    while (i <= n-1)
        if modulo(i, 2) == 0 then
            summ = summ + 4*y(i)
        else
            summ = summ + 2*y(i)
        end
        i = i + 1
    end
    CS13 = (h/3) * (y(1) + summ + y(n))

    mprintf("Approximated Integral = %.6f", CS13)
endfunction

function CompositeSimpson38()
    n = 7
    x = [0; 1/6; 1/3; 1/2; 2/3; 5/6; 1]
    y = [0; 1/36; 1/9; 1/4; 4/9; 25/36; 1]
    h = (x(n) - x(1)) / (n-1)

    summ = 0
    i = 2
    while (i <= n-1)
        if modulo(i-1, 3) == 0 then
            summ = summ + 2*y(i)
        else
            summ = summ + 3*y(i)
        end
        i = i + 1
    end
    CS38 = (3*h/8) * (y(1) + summ + y(n))

    mprintf("Approximated Integral = %.6f", CS38)
endfunction

mprintf("Call BasicTrapezoidal()\n")
mprintf("BASIC TRAPEZOIDAL EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (1,1)\n")
mprintf("  Exact Solution = 0.333333\n\n")

mprintf("Call BasicSimpson13()\n")
mprintf("BASIC SIMPSON 1/3 EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (0.5,0.25) (1,1)\n")
mprintf("  Exact Solution = 0.333333\n\n")

mprintf("Call BasicSimpson38()\n")
mprintf("BASIC SIMPSON 3/8 EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (0.3333,0.1111) (0.6667,0.4444) (1,1)\n")
mprintf("  Exact Solution = 0.333333\n\n")

mprintf("Call CompositeTrapezoidal()\n")
mprintf("COMPOSITE TRAPEZOIDAL EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (0.25,0.0625) (0.5,0.25) (0.75,0.5625) (1,1)\n")
mprintf("  Step size h = 0.25\n")
mprintf("  Exact Solution = 0.333333\n\n")

mprintf("Call CompositeSimpson13()\n")
mprintf("COMPOSITE SIMPSON 1/3 EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (0.25,0.0625) (0.5,0.25) (0.75,0.5625) (1,1)\n")
mprintf("  Step size h = 0.25\n")
mprintf("  Exact Solution = 0.333333\n\n")

mprintf("Call CompositeSimpson38()\n")
mprintf("COMPOSITE SIMPSON 3/8 EXAMPLE\n")
mprintf("Integrate f(x) = x^2 from 0 to 1\n")
mprintf("  Data Points: (0,0) (0.1667,0.0278) (0.3333,0.1111) (0.5,0.25) (0.6667,0.4444) (0.8333,0.6944) (1,1)\n")
mprintf("  Step size h = 0.1667\n")
mprintf("  Exact Solution = 0.333333\n\n")

function EulerMethod()
    deff("z = f(t, w)", "z = w - t^2 + 1")

    t0        = 0
    w_init    = 0.5
    step_size = 0.2
    steps     = 4

    t_vals    = zeros(steps + 1, 1)
    t_vals(1) = t0
    idx = 1
    while (idx <= steps)
        t_vals(idx + 1) = t_vals(idx) + step_size
        idx = idx + 1
    end

    w_vals    = zeros(steps + 1, 1)
    w_vals(1) = w_init

    mprintf("%-20s %-20s %-20s %-20s %-20s\n", "i", "t", "w", "slope = k1", "w_{n+1}")

    idx = 0
    while (idx <= steps - 1)
        slope1          = step_size * f(t_vals(idx + 1), w_vals(idx + 1))
        w_next          = w_vals(idx + 1) + slope1
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", idx, t_vals(idx + 1), w_vals(idx + 1), slope1, w_next)
        w_vals(idx + 2) = w_next
        idx = idx + 1
    end
endfunction

function HeunMethod()
    deff("z = f(t, w)", "z = w - t^2 + 1")

    t0        = 0
    w_init    = 0.5
    step_size = 0.2
    steps     = 4

    t_vals    = zeros(steps + 1, 1)
    t_vals(1) = t0
    idx = 1
    while (idx <= steps)
        t_vals(idx + 1) = t_vals(idx) + step_size
        idx = idx + 1
    end

    w_vals    = zeros(steps + 1, 1)
    w_vals(1) = w_init

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "t", "w", "k1", "k2", "delta w", "w_{n+1}")

    idx = 0
    while (idx <= steps - 1)
        slope1          = step_size * f(t_vals(idx + 1), w_vals(idx + 1))
        slope2          = step_size * f(t_vals(idx + 1) + step_size, w_vals(idx + 1) + slope1)
        avg_slope       = (slope1 + slope2) / 2
        w_next          = w_vals(idx + 1) + avg_slope
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", idx, t_vals(idx + 1), w_vals(idx + 1), slope1, slope2, avg_slope, w_next)
        w_vals(idx + 2) = w_next
        idx = idx + 1
    end
endfunction

function RungeKutta3()
    deff("z = f(t, w)", "z = w - t^2 + 1")

    t0        = 0
    w_init    = 0.5
    step_size = 0.2
    steps     = 4

    t_vals    = zeros(steps + 1, 1)
    t_vals(1) = t0
    idx = 1
    while (idx <= steps)
        t_vals(idx + 1) = t_vals(idx) + step_size
        idx = idx + 1
    end

    w_vals    = zeros(steps + 1, 1)
    w_vals(1) = w_init

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "t", "w", "k1", "k2", "k3", "delta w", "w_{n+1}")

    idx = 0
    while (idx <= steps - 1)
        slope1          = step_size * f(t_vals(idx + 1),                      w_vals(idx + 1))
        slope2          = step_size * f(t_vals(idx + 1) + step_size/3,        w_vals(idx + 1) + slope1/3)
        slope3          = step_size * f(t_vals(idx + 1) + (2/3)*step_size,    w_vals(idx + 1) + (2/3)*slope2)
        weighted        = (slope1 + 3*slope3) / 4
        w_next          = w_vals(idx + 1) + weighted
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", idx, t_vals(idx + 1), w_vals(idx + 1), slope1, slope2, slope3, weighted, w_next)
        w_vals(idx + 2) = w_next
        idx = idx + 1
    end
endfunction

function RungeKutta4()
    deff("z = f(t, w)", "z = w - t^2 + 1")

    t0        = 0
    w_init    = 0.5
    step_size = 0.2
    steps     = 4

    t_vals    = zeros(steps + 1, 1)
    t_vals(1) = t0
    idx = 1
    while (idx <= steps)
        t_vals(idx + 1) = t_vals(idx) + step_size
        idx = idx + 1
    end

    w_vals    = zeros(steps + 1, 1)
    w_vals(1) = w_init

    mprintf("%-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s %-20s\n", "i", "t", "w", "k1", "k2", "k3", "k4", "delta w", "w_{n+1}")

    idx = 0
    while (idx <= steps - 1)
        slope1          = step_size * f(t_vals(idx + 1),                  w_vals(idx + 1))
        slope2          = step_size * f(t_vals(idx + 1) + step_size/2,    w_vals(idx + 1) + slope1/2)
        slope3          = step_size * f(t_vals(idx + 1) + step_size/2,    w_vals(idx + 1) + slope2/2)
        slope4          = step_size * f(t_vals(idx + 1) + step_size,      w_vals(idx + 1) + slope3)
        weighted        = (slope1 + 2*slope2 + 2*slope3 + slope4) / 6
        w_next          = w_vals(idx + 1) + weighted
        mprintf("%-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g %-20.8g\n", idx, t_vals(idx + 1), w_vals(idx + 1), slope1, slope2, slope3, slope4, weighted, w_next)
        w_vals(idx + 2) = w_next
        idx = idx + 1
    end
endfunction

mprintf("Call EulerMethod()\n")
mprintf("EULER METHOD EXAMPLE\n")
mprintf("  Solve: dw/dt = w - t^2 + 1,  w(0) = 0.5\n")
mprintf("  Step size h = 0.2,  from t = 0 to t = 0.8\n")
mprintf("  Exact solution: w(t) = (t+1)^2 - 0.5*exp(t)\n")
mprintf("  Exact value at t = 0.8: w(0.8) = 2.1272\n\n")

mprintf("Call HeunMethod()\n")
mprintf("HEUN METHOD EXAMPLE\n")
mprintf("  Solve: dw/dt = w - t^2 + 1,  w(0) = 0.5\n")
mprintf("  Step size h = 0.2,  from t = 0 to t = 0.8\n")
mprintf("  Exact solution: w(t) = (t+1)^2 - 0.5*exp(t)\n")
mprintf("  Exact value at t = 0.8: w(0.8) = 2.1272\n\n")

mprintf("Call RungeKutta3()\n")
mprintf("3RD-ORDER RUNGE-KUTTA EXAMPLE\n")
mprintf("  Solve: dw/dt = w - t^2 + 1,  w(0) = 0.5\n")
mprintf("  Step size h = 0.2,  from t = 0 to t = 0.8\n")
mprintf("  Exact solution: w(t) = (t+1)^2 - 0.5*exp(t)\n")
mprintf("  Exact value at t = 0.8: w(0.8) = 2.1272\n\n")

mprintf("Call RungeKutta4()\n")
mprintf("4TH-ORDER RUNGE-KUTTA EXAMPLE\n")
mprintf("  Solve: dw/dt = w - t^2 + 1,  w(0) = 0.5\n")
mprintf("  Step size h = 0.2,  from t = 0 to t = 0.8\n")
mprintf("  Exact solution: w(t) = (t+1)^2 - 0.5*exp(t)\n")
mprintf("  Exact value at t = 0.8: w(0.8) = 2.1272\n\n")
