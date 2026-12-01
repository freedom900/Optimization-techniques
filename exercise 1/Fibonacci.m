%Fibonacci
% I downloaded the symbolic math toolbox to use the function fibonacci
clear

% Select function to analyze
fprintf('Select function to analyze:\n1: f1(x) = (x - 1)^2 + x * log(x + 3)\n');
fprintf('2: f2(x) = exp(-2 * x) + (x - 2)^2\n');
fprintf('3: f3(x) = exp(x) * (x^3 - 1) + (x - 1) * sin(x)\n');
choice = input('Enter function number (1, 2, or 3): ');

while(choice < 1 || choice > 3)
    fprintf('Invalid selection. Please select 1, 2, or 3.');
    choice = input('Enter function number (1, 2, or 3): ');
end

% Define functions
functions = {
    @(x) (x - 1)^2 + x * log(x + 3);    % f1
    @(x) exp(-2 * x) + (x - 2)^2;       % f2
    @(x) exp(x) * (x^3 - 1) + (x - 1) * sin(x);  % f3
};

% Chosen function
f = functions{choice};

% Initial values
a = [];
b = [];
a(1) = -1; 
b(1) = 3;

n = 2; % Number of times the function will be evaluated
l = 0.002:0.01:0.1;
epsilon = 0.001; 

% Algorithm
for m=1:length(l)
    l_val = l(m);
    k = Fib(f,a,b,n,epsilon,l_val);
    max_iterations(m) = k;
end

% Max number of iterations according to the different values of l
figure
hold on
plot(l, max_iterations);    
hold off
ylabel("Number of iterations");
xlabel("L value");
title("Convergence of the method");
 
%% Create method
function k = Fib(f,a,b,n,eps,l_val)
    k = 1;
    x = [];
    F(1) = 1;
    F(2) = 1;

    while(F(n)<=b(1)-a(1)/l_val)
        F(n+1)=F(n)+F(n-1);
        n = n + 1;
    end
    F(n+1)=F(n)+F(n-1);

    x(1,1) = a(1) + (F(n-2) / F(n)) * (b(1) - a(1));
    x(2,1) = a(1) + (F(n-1) / F(n)) * (b(1) - a(1));
    x1k = x(1,1);
    x2k = x(2,1);

    while (b(k)-a(k) >= l_val)
        if f(x1k) > f(x2k)
            a(k+1) = x(1,k);
            b(k+1) = b(k);
            x(1,k+1) = x(2,k);
            x(2,k+1) = a(k+1) + (F(n-k-1) / F(n-k)) * (b(k+1) - a(k+1));
        else
            a(k+1) = a(k);
            b(k+1) = x(2,k);
            x(2,k+1) = x(1,k);
            x(1,k+1) = a(k+1) + (fibonacci(n-k-2)  / F(n-k)) * (b(k+1) - a(k+1));
        end
        x1k = x(1,k);
        x2k = x(2,k);

        if k == (n - 2)
            x(1,n) = x(1,n-1);
            x(2,n) = x(1,n-1) + eps;        
            x1n = x(1,n);
            x2n = x(2,n);
            if f(x1n) > f(x2n)
                a(n) = x(1,n);
                b(n) = b(n-1);
            else
                a(n) = a(n-1);
                b(n) = x(2,n);
            end
            break;
        end
        k = k + 1;
    end
 
    fprintf('The minimum of this function is located at the range [%.3f , %.3f]. \n',a(n),b(n))
    
    % Plot (k,a_k) and (k,b_k) in the same figure
    figure
    title("Change of range l="+l_val)
    xvalues = linspace(1,b(1),n);
    hold on  
    plot(xvalues,a)
    plot(xvalues,b)
    xlabel("Number of iterations")
    hold off
    legend("a", "b")
end
