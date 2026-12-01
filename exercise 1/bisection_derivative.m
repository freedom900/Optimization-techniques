% Bisection with derivatives
clear 

% Initial values
a = [];
b = [];
a(1) = -1; 
b(1) = 3;
x = [];
l = 0.002:0.005:0.05;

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
    @(x) (x - 1)^2 + x * log(x + 3);            % f1
    @(x) exp(-2 * x) + (x - 2)^2;               % f2
    @(x) exp(x) * (x^3 - 1) + (x - 1) * sin(x); % f3
};

% Chosen function
f = functions{choice};

% Define derivative
df_choice = {
    @(x) log(x + 3) + x / (x + 3) + 2 * (x - 1);
    @(x) 2 * (x - 2) - 2 * exp(-2 * x);
    @(x) sin(x) + (x - 1) * cos(x) + (x^3 + 3 * x^2 - 1);
};

% Chosen derivative
df = df_choice{choice};

for m=1:length(l)
    l_val = l(m);
    k = bisection_der(df, a, b, l_val);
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


%% Create the method
function k = bisection_der(df,a,b,l_val)
    kData=[];
    k = 1;
    n = 1;
    while (l_val / (b(1) - a(1))) < (1/2)^n
        n = n + 1;
    end
    while (k <= n)
        x(k) = (a(k) + b(k)) / 2;
        df1 = df(x(k));
        if (df1 == 0)
            fprintf('The minimum of this function is %.3f', x(k))
            break;
        elseif (df1 > 0)
            a(k+1) = a(k);
            b(k+1) = x(k);
        elseif (df1 < 0)
            a(k+1) = x(k);
            b(k+1) = b(k);
        end 
        kData(k) = k;
        k = k + 1;
    end
    kData(k) = k;
    
    fprintf('The minimum of this function is located at the range [%.3f , %.3f]. \n',a(n+1),b(n+1))

    % Plot (k,a_k) and (k,b_k) in the same figure
    figure
    title("Change of range for l="+l_val)
    hold on  
    plot(kData,a)
    plot(kData,b)
    xlabel("Number of iterations")
    hold off
    legend("a", "b")
end