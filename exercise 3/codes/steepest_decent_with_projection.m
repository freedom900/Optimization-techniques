clear

%Initial function
f  = @(x1,x2) x1^2 / 3 + 3*x2^2;

%Calculate the gradient using symbolic functions
syms x1 x2;
f_sym = f(x1, x2);
grad_f = gradient(f_sym, [x1, x2]);

%Turn the gradient back to function handle because symblolic functions do
%not work properly
gradf = matlabFunction(grad_f, 'Vars', [x1, x2]);

%Initial points
x1Data(1) = 5;
x2Data(1) = -5;
xk = [x1Data(1), x2Data(1)];
xk = projection(xk);

%Variables
sk = 5;
eps = 0.01;
gammak = 0.5;
k = 1;

%Method
while (norm(gradf(xk(1), xk(2))) >= eps)
    g = gradf(xk(1), xk(2));    
    xbar = projection(xk - sk * g);
    xk = xk + gammak*(xbar - xk);
    x1Data(k+1) = xk(1);
    x2Data(k+1) = xk(2);
    k = k + 1;
    if k>1000
        break;
    end
end


%Plot the convergence
figure
kData = linspace(0,k,k);
plot(kData, x1Data)
hold on
plot(kData, x2Data)
xlabel("Iterations")
title("Convergence with a stable γ_κ = " +gammak)
hold off
fprintf("The minimum of f(x1,x2) is located at x1 = " +x1Data(k) +", x2 = "+x2Data(k))
legend("x1", "x2");

%Plot the direction
figure
plot_direction(x1Data,x2Data);
hold on;
fcontour(f, 'linewidth', 1.5); %plots isobaric circles, not necessary but helps to understand the change of the direction better
title('Gradient descent with projection');
xlabel('x1 values');
ylabel('x2 values');
hold off;

function proj = projection(x)
a = [-10 -8];
b = [5 12];
    if x(1)<a(1)
        proj(1) = a(1);
    elseif x(1)>b(1)
        proj(1) = b(1);
    else
        proj(1) = x(1);
    end
    
    if x(2)<a(2)
        proj(2) = a(2);
    elseif x(2)>b(2)
        proj(2) = b(2);
    else 
        proj(2) = x(2);
    end
end
