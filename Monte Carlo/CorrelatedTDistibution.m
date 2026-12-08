% Synthetic Stock Information:
mu = [0.12 0.3 0.06];
Sigma = [0.0400  0.0250  0.0180; 0.0250  0.0625  0.0300; 0.0180  0.0300  0.0900];

% Perform The Simulation:
nu = 5;
L = chol(Sigma * (nu - 2) / nu, "lower");   
Z = randn(10000, 3);
W = sum(randn(10000, nu).^2, 2);            
R = mu + (Z * L') .* sqrt(nu ./ W);  

% Simulate Portfolio Returns:
W = [0.3 0.4 0.3];
R_p = R * W';
expected_return = mean(R_p);
disp(expected_return);