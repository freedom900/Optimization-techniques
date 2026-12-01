clear

% Initial function
f  = @(x,y) x^5 * exp(-x^2 -y^2);

% Calculate the gradient using symbolic functions
syms x y;
f_sym = f(x, y);
grad_f = gradient(f_sym, [x, y]);

% Turn the gradient back to function handle
gradf = matlabFunction(grad_f, 'Vars', [x, y]);

% Initial points 
%%% (0,0) , (-1,1) , (1, -1)
xData(1) = -1; %x0
yData(1) = 1; %y0 

% Variables
gamma = 1; % Keep gamma stable
eps = 0.001;
k = 1;
kData(1) = k;
g = gradf(xData(k), yData(k));

while (norm(g) >= eps)
    xData(k+1) = xData(k) - gamma * g(1);
    yData(k+1) = yData(k) - gamma * g(2);
    k = k + 1; % Iterations
    kData(k) = k;
    g = gradf(xData(k), yData(k));
end

% Plot the convergence
figure
plot(kData, xData)
hold on
plot(kData, yData)
xlabel("Iterations")
title("Convergence with a constant γ_κ = " +gamma)
hold off
fprintf("The minimum of f(x,y) is located at x = " +xData(k) +", y = "+yData(k))
