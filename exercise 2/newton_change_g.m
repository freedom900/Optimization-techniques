clear

% Initial function
f  = @(x,y) x^5 * exp(-x^2 -y^2);

% Calculate the gradient and hessian using symbolic functions
syms x y;
f_sym = f(x, y);
grad_f = gradient(f_sym, [x, y]);
hessian_f = hessian(f_sym, [x, y]);

% Turn the gradient and hessian back to function handle
gradf = matlabFunction(grad_f, 'Vars', [x, y]);
hessianf = matlabFunction(hessian_f, 'Vars', [x, y]);

% Initial points 
%%% (0,0) , (-1,1) , (1, -1)
xData(1) = 1; %x0
yData(1) = -1; %y0 

% Variables
gammak = 1;
eps = 0.001;
k = 1;
kData(1) = k;
g = gradf(xData(k),yData(k));

while (norm(g) >= eps)
    c = hessianf(xData(k), yData(k));
    p = inv(c);
    d = (-p * g); % Direction
    f_new = @(gamma) f(xData(k)+gamma*d(1), yData(k)+gamma*d(2));
    gammak = fminsearch(f_new, 0);
    xData(k+1) = xData(k) + gammak * d(1);
    yData(k+1) = yData(k) + gammak * d(2);
    gData(k) = gammak;
    k = k + 1;   
    kData(k) = k;
    g = gradf(xData(k), yData(k));
end
gData(k) = gammak;

% Plot the convergence
figure
plot(kData, xData)
hold on
plot(kData, yData)
xlabel("Iterations")
title("Convergence with a final γ_κ = " +gammak)
hold off

% Plot the change of gammak
figure
plot(kData,gData)
title("Change of γ_κ")
xlabel("Iterations")
ylabel("γ_κ")
fprintf("The minimum of f(x,y) is located at x = " +xData(k) +", y = "+yData(k))