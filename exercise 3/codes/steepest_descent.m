clear

%Initial function
f  = @(x1,x2) x1^2 / 3 + 3*x2^2;

%Calculate the gradient using symbolic functions
syms x1 x2;
f_sym = f(x1, x2);
grad_f = gradient(f_sym, [x1, x2]);

%Turn the gradient back to function handle because symblolic functions do
%not work properly (yes it took me a really long time to find this problem)
gradf = matlabFunction(grad_f, 'Vars', [x1, x2]);

% Initial points
x1Data(1) = 3;
x2Data(1) = 2;
xk = [x1Data(1), x2Data(1)];

% variables
gamma = 5; %keep gamma stable
eps = 0.001;
k = 1;
kData(1) = k;

while (norm(gradf(x1Data(k), x2Data(k))) >= eps)
    g = gradf(xk(1), xk(2));
    xk = xk - gamma * g;
    x1Data(k+1) = xk(1);
    x2Data(k+1) = xk(2);
    k = k + 1; %iterations
    kData(k) = k;

end

%Plot the convergence
figure
plot(kData, x1Data)
hold on
plot(kData, x2Data)
xlabel("Iterations")
title("Convergence with a stable γ_κ = " +gamma)
hold off
fprintf("The minimum of f(x1,x2) is located at x1 = " +x1Data(k) +", x2 = "+x2Data(k))


%Plot the direction
figure
plot_direction(x1Data,x2Data);
hold on;
fcontour(f, 'linewidth', 1.5); %plots isobaric circles, not necessary but helps to understand the change of the direction better
title('Gradient descent with projection');
xlabel('x1 values');
ylabel('x2 values');
hold off;

