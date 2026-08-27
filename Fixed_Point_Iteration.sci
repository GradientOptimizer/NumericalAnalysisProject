//clear 
//clc 

//funcprot(0) // ignores trivial warning when mathematical function f(x) is redefined

// x = FPI(initial guess, tolerance, max number of iterations)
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

//x = FPIsolver()
