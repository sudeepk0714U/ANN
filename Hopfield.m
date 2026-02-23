
clc;
clear;close all;
p1 = [1;-1;1;-1];
p2 = [1;1;-1;-1];
Patterns = [p1 p2];

N = size(Patterns,1);
w = zeros(N,N);

for k = 1:size(Patterns,2)
    w = w + Patterns(:,k) * Patterns(:,k)';
end
w = w - diag(diag(w));

disp("Weight Matrix");
disp(w);

x = [0;0;0;0];
fprintf("Initial input x:\n");
disp(x);

x_old = x;
for iter = 1:10
    x_new = x_old;
    
    for i = 1:N
        h = w(i,:) * x_new;
        
        if h >= 0
            x_new(i) = 1;
        else
            x_new(i) = -1;


        end
    end
    
    fprintf("Iteration %d:\n", iter);
    disp(x_new);
    
    if isequal(x_new, x_old)
        disp("Network has converged.");
        break;
    end
    
    x_old = x_new;
end

fprintf("Final output:\n");
disp(x_new);