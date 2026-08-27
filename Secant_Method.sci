//clear 
//clc 

//funcprot(0) // ignores trivial warning when mathematical function f(x) is redefined

// x = Secant(x_0, x_1, tolerance, max number of iterations)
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

//x = Secantsolver()
