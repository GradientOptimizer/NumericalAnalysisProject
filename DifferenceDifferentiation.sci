clear 
clc 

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

// [dxff, dxfb, dxfc, dxfs, dxf3f, dxf3b] = DDsolver()
