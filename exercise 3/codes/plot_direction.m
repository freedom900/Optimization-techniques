function [h1, h2] = plot_direction (x, y)
%Plotting x-y variables with direction indicating vector to the next element.
m = 0.5;

lenTime = length(x);

p0 = 1:(lenTime-1);
p1 = p0 + 1;

x0 = x(p0);
y0 = y(p0);

x1 = x(p1);
y1 = y(p1);

px = (x1 - x0) * m;
py = (y1 - y0) * m;

h1 = plot (x, y, '-o', 'linewidth', 1.5); hold on;
h2 = quiver (x0,y0, px, py, 0, 'r', 'linewidth', 1.5); grid on; hold off
axis equal