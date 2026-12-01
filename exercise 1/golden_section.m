% Golden section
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
gamma = 0.618;

l = 0.002:0.005:0.05;

for n=1:length(l)
    l_val = l(n);
    k = golden_sec(f,a,b,gamma,l_val);
    max_iterations(n) = k;
end

% Plot max number of iterations in relation to the different values of l
figure
hold on
plot(l,max_iterations);    
hold off
xlabel("L value");
ylabel("Number of iterations");
title("Convergence of the method");


%% Create the method
function k = golden_sec(f,a,b,gamma,l_val)
    x = [];
    kData=[];
    k = 1;
    x(1,1) = a(1)+(1-gamma)*(b(1)-a(1));
    x(2,1) = a(1)+gamma*(b(1)-a(1));
    while ((b(k)-a(k))>l_val)
        if f(x(1,k))> f(x(2,k))
            a(k+1) = x(1,k);
            b(k+1) = b(k);
            x(1,k+1) = x(2,k);
            x(2,k+1) = a(k+1)+gamma*(b(k+1)-a(k+1));
        else
            a(k+1) = a(k);
            b(k+1) = x(2,k);
            x(1,k+1) = a(k+1)+(1-gamma)*(b(k+1)-a(k+1));
            x(2,k+1) = x(1,k);
        end
        kData(k) = k;
        k = k+1;
    end
    kData(k) = k;
    fprintf('The minimum of this function for l=%f is located at the range [%.3f , %.3f]. \n', l_val,a(k),b(k));


    %plot (k,a_k) and (k,b_k) in the same figure
    figure
    title("Change of range for l="+l_val)
    hold on  
    plot(kData,a)
    plot(kData,b)
    hold off
    xlabel("Number of iterations");
    legend("a", "b")

end
