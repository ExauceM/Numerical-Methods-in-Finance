% One Dimensional Interpolation:
x = 1:10;
y = 2:2:20;
est_pnts = zeros(1, 8); 

for i = 1:(length(x) - 2)
    est_pnts(i) = y(i) + (x(i+1)-x(i)) * (y(i+2) - y(i))/(x(i+2) - x(i));
end

%disp(est_pnts)
%disp(y(2:9))
bi_guess = zeros(8, 8);

% Two Dimensional Interpolation:
[X, Y] = meshgrid(x, y);
Z = 3*X + 5*Y;

for i = 1:(length(y)-2)
    for j = 1:(length(x)-2)
        z_0 = Z(i,j) + (x(j+1)-x(j))*(Z(i, j+2)-Z(i, j))/(x(j+2)-x(j));
        z_1 = Z(i+2,j) + (x(j+1)-x(j))*(Z(i+2, j+2)-Z(i+2, j))/(x(j+2)-x(j));
        bi_guess(i, j) = z_0 + (y(i+1)-y(i))*(z_1-z_0)/(y(i+2)-y(i));
    end
end
%disp(Z(2:9, 2:9))
%disp(bi_guess)

% Using Built-in Functions:
known_x = x(2:2:end);
known_y = y(2:2:end);
yq = interp1(x, y, x(2:10));
disp(yq);
disp(est_pnts)





