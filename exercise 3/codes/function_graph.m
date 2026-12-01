clear

%function
f  = @(x1,x2) x1.^2 ./ 3 + 3.*(x2.^2);

% create x and y grid
[x1, x2] = meshgrid(-2.5:0.1:2.5, -2:0.1:2);

% Calculate z
z = f(x1, x2);

% Create graph
figure;
surf(x1, x2, z);
title('Function f(x, y) = x_1^2 /3 + 3*x_2^2');
xlabel('x_1');
ylabel('x_2');
zlabel('f(x_1, x_2)');

colorbar;
