%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Vandermonde Method:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

x = 1:4;
y = 3:2:10;
poly_mat = zeros(4, 4);

% Populate The Polynomial Matrix:
for i = 1:length(x)
    for j  = 1:length(x)
        poly_mat(i, j) = x(i)^(j-1);
    end
end

% Perform The Interpolation:
a = poly_mat \ y';
%disp(a);

% Interpolate A Point:
y_1 = 1.5.^(0:3) * a;
%disp(y_1)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lagrangian Weights Method:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Recover The Function:
function output = lagrange_method(x_known, y_known, x_want)
    output = 0;
    for i = 1:length(x_known)
        L = 1;
        for j = 1:length(y_known)
            if j ~= i
                L = L * (x_want - x_known(j))/(x_known(i) - x_known(j));
            end
        end
        output = output + y_known(i) * L;
    end
end

% Perform The Interpolation:
disp(lagrange_method(x, y, 1.5));


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Using Built-In Functions:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Vandermonde Method:
V = vander(x);
a = V \ y(:);
%disp(a)

% Lagrangian Method:
p_x = polyfit(x, y, length(x) - 1);
p_new = polyval(p_x, 1.5);
disp(p_new)