
//clear 
//clc 

function [L, U] = Doolittle(A, n)
    Ld = eye(n, n)
    Ud = zeros(n, n)

    for i = 1:n 
        for j = 1:n
            subtrahend = 0
            
            for k = 1:n
                subtrahend = subtrahend + Ld(i, k) * Ud(k, j)  

            end 
            delta_A = A(i, j) - subtrahend

            if (i <= j) then 
                Ud(i, j) = delta_A / Ld(i, i)

            else // i > j
                Ld(i, j) = delta_A / Ud(j, j)

            end 
        end 
    end    
    D = Ld*Ud
    mprintf("Doolittles Algorithm\n")
    mprintf("\nmatrix L\n")
    disp(Ld)
    mprintf("\nmatrix U\n")
    disp(Ud)
    mprintf("\nmatrix multiplication of LU\n")
    disp(D)

    // Output Validator
    // There may be inprecisions due to floating-point arithmetic error
    if (max(abs(A - D)) < 1e-10) then
        mprintf("LU = A for Doolittles algorithm\n")
        mprintf("Output saved to variables L and U")
        L = Ld
        U = Ud

    else 
        mprintf("Algorithm is incorrect for Doolittles, session terminated")
        abort  // stops script entirely

    end 
endfunction

function [L, U] = Crout(A, n) 
    Lc = zeros(n, n)
    Uc = eye(n, n)

    for i = 1:n 
        for j = 1:n
            subtrahend = 0
            
            for k = 1:n
                subtrahend = subtrahend + Lc(i, k) * Uc(k, j)  

            end 
            delta_A = A(i, j) - subtrahend

            if (i >= j) then 
                Lc(i, j) = delta_A / Uc(j, j)

            else // i < j
                Uc(i, j) = delta_A / Lc(i, i)

            end 
        end 
    end    
    C = Lc*Uc
    mprintf("Crouts Algorithm\n")
    mprintf("\nmatrix L\n")
    disp(Lc)
    mprintf("\nmatrix U\n")
    disp(Uc)
    mprintf("\nmatrix multiplication of LU\n")
    disp(C)

    // Output Validator
    // There may be inprecisions due to floating-point arithmetic error
    if (max(abs(A - C)) < 1e-10) then
        mprintf("LU = A for Crouts algorithm\n")
        mprintf("Output saved to variables L and U")
        L = Lc
        U = Uc

    else 
        mprintf("Algorithm is incorrect for Crouts, session terminated")
        abort  // stops script entirely

    end 
endfunction

function [L,U] = LUsolver()
    [A, n] = matrixInputLU()
    mprintf("Your matrix A is\n")
    disp(A)

    mprintf("Press 1 for Doolittle (Ones for diagonal of matrix L)\n")
    mprintf("Press 2 for Crout (Ones for diagonal of matrix U)\n")
    str = stripblanks(input("User Input: ", "string"))

    while (str ~= "1" & str ~= "2")
        mprintf("Incorrect input!")
        str = stripblanks(input("Enter input again: ", "string"))

    end 

    if (str == "1") then
        [L, U] = Doolittle(A, n)
    
    else  // if str == "2" 
        [L, U] = Crout(A, n)

    end 
    mprintf("\nMessage to User:\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
    str = stripblanks(input("User Input: ", "string"))

    while %T 
        while (str ~= "1" & str ~= "2" & str ~= "3" & str ~= "4")
            mprintf("User Error; Wrong Input!\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
            str = stripblanks(input("User Input: ", "string"))

        end 

        if (str == "1") then
            [L, U] = Doolittle(A, n)

        elseif (str == "2") then 
            [L, U] = Crout(A, n)

        elseif (str == "3") then 
            [A, n] = matrixInputLU()
            mprintf("Your matrix A is\n")
            disp(A)

        else 
            mprintf("Goodbye!\nType [L, U] = LUsolver() to call us again.\n")
            mprintf("LU-Decomposition saved in variables L and U")
            break

        end 
        mprintf("\nMessage to User:\nPress 1 to try Doolittle Algorithm\nPress 2 to try Crout Algorithm\nPress 3 to try another matrix A\nPress 4 to end program")
        str = stripblanks(input("User Input: ", "string"))

    end 
endfunction

//[L, U] = LUsolver()
