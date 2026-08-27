clear 
clc 

funcprot(0) // ignores trivial warning when mathematical function f(x) is redefined

// Fix: Use console PWD instead of volatile get_absolute_file_path to handle sleep/wake bugs.
path = pwd();

// Fix: Ensure the path handles trailing slashes correctly regardless of OS (Windows vs Mac/Linux)
if part(path, length(path)) <> filesep() then
    path = path + filesep();
end

// Load shared utilities first
exec(path + 'Utilities.sci', -1)

// Root Finding Methods
exec(path + 'Bisection_Method.sci', -1)
exec(path + 'Secant_Method.sci', -1)
exec(path + 'Regula_Falsi.sci', -1)
exec(path + 'Newton_Method_limitDefinition.sci', -1)
exec(path + 'Fixed_Point_Iteration.sci', -1)

// Matrix Methods
exec(path + 'LU_Decomposition.sci', -1)
exec(path + 'Gauss.sci', -1)

// Polynomial Interpolation
exec(path + 'LagrangeInterpolation.sci', -1)
exec(path + 'NDD.sci', -1)
exec(path + 'NFD.sci', -1)
exec(path + 'NBD.sci', -1)

// Spline Interpolation
exec(path + 'LinearSpline.sci', -1)
exec(path + 'QuadraticSpline.sci', -1)
exec(path + 'CubicSpline.sci', -1)

// Numerical Differentiation
exec(path + 'dxNFD.sci', -1)

// Command Interface Output
mprintf("For Root Finding Methods, Type and Enter:\n")
mprintf("x = Bisolver()\n")
mprintf("x = Secantsolver()\n")
mprintf("x = Falsisolver()\n")
mprintf("x = Newtonsolver()\n")
mprintf("x = FPIsolver()\n")

mprintf("\nFor Matrix Numerical Algebra Methods:\n")
mprintf("[L, U] = LUsolver()\n")
mprintf("vx = GaussSolver()\n")

mprintf("\nFor Polynomial Interpolation Methods:\n")
mprintf("[y_new, P] = Lagsolver()\n")
mprintf("[f, P, y_new] = NDDsolver()\n")
mprintf("[f, P, y_new] = NFDsolver()\n")
mprintf("[f, P, y_new] = NBDsolver()\n")

mprintf("\nFor Spline Interpolation Methods:\n")
mprintf("lspline = linearIntsolver()\n")
mprintf("qspline = quadIntsolver()\n")
mprintf("cspline = cubicIntsolver()\n")

mprintf("\nFor Numerical Differentiation:\n")
mprintf("[dy_dx, d2y_dx2, d3y_dx3] = dxNFDsolver()\n")