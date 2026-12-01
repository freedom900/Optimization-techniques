clear

% Function
f = @(x, y) x.^5 .* exp(-x.^2 - y.^2);

% Create x and y grid
[x, y] = meshgrid(-2.5:0.1:2.5, -2:0.1:2);

% Calculate z
z = f(x, y);

% Create graph
figure;
surf(x, y, z);
title('Function f(x, y) = x^5 * e^{(-x^2-y^2)}');
xlabel('x');
ylabel('y');
zlabel('f(x, y)');
colorbar;
