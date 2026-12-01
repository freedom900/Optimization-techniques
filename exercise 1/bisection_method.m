% Bisection method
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

% Select e and l values
fprintf('Select the e and l values you want to use:\n');
fprintf('1: l = 0.01 and e in range (0.0001, 0.005) with a step of 0.0005\n');
fprintf('2: e = 0.001 and l in range (0.002, 0.05) with a step of 0.005\n');
mode = input('Enter the mode number (1, or 2):');

switch mode
    case 1
        l = 0.01;
        epsilon  = 0.0001:0.0005:0.005;
    case 2
        l = 0.002:0.005:0.05;
        epsilon = 0.001;
    otherwise
        fprintf('Invalid selection. Please select 1 or 2.');
        mode = input('Enter the mode number (1, or 2):');
end


% Initialize boundary values
a = [];
b = [];
a(1) = -1;
b(1) = 3;

for m=1:length(epsilon)
    for n=1:length(l)
        eps = epsilon(m);
        l_val = l(n);
        k = bisection(f,a,b,eps,l_val);
        max_iterations(n) = k;
        max_iterations_e(m) = k;
    end
end


% Plot max number of iterations in relation to the different values of l and epsilon
figure
hold on
switch mode
    case 1
        plot(epsilon,max_iterations_e);
        xlabel("Epsilon");
    case 2
        plot(l,max_iterations);
        xlabel("L value");
    otherwise
        error('Invalid selection. Please run again and select 1 or 2.');
end        
hold off
ylabel("Number of iterations");
title("Convergence of the bisection method for f");

%% Create the method
function k = bisection(f,a,b,eps,l_val)   
    x = [];
    kData=[];
    k = 1;
 
    while ((b(k)-a(k))>=l_val)
        x(1,k) = (a(k)+b(k))/2 - eps;
        x(2,k) = (a(k)+b(k))/2 + eps;
        if (f(x(1,k))<f(x(2,k)))
            a(k+1) = a(k);
            b(k+1) = x(2,k);
        else
            a(k+1) = x(1,k);
            b(k+1) = b(k);
        end
        kData(k) = k;
        k = k + 1;
    end
    kData(k) = k;
    fprintf('The minimum of this function for epsilon=%.4f  and l=%.4f is located at the range [%.3f , %.3f]. \n', eps,l_val,a(k),b(k));


    %plot (k,a_k) and (k,b_k) in the same figure
    figure
    title("Change of range for epsilon=" +eps+" and l="+l_val)
    hold on  
    plot(kData,a)
    plot(kData,b)
    hold off
    xlabel("Number of iterations");
    legend("a", "b")
end
