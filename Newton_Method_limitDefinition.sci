//clear 
//clc 

//funcprot(0) // ignores trivial warning when mathematical function f(x) is redefined

// x = Newton(initial guess, tolerance, max number of iterations)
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

//x = Newtonsolver()
