//clear 
//clc 

//funcprot(0)  // ignores trivial warning when mathematical function f(x) is redefined

// x = Falsi(x_0, x_1, tolerance, max number of iterations)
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

//x = Falsisolver()
