//clear 
//clc 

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

//vx = GaussSolver()
// Diagonal Dominance code not yet written
