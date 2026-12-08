%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Simulating Correlated Multivariate Normal Returns
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Synthetic Stock Information:
mu = [0.12 0.3 0.06];
Sigma = [0.0400  0.0250  0.0180; 0.0250  0.0625  0.0300; 0.0180  0.0300  0.0900];

% Perform The Simulation:
L = chol(Sigma, "lower");
Z = randn(10000, 3);
R = mu + Z * L';
%disp(R(1:6, :));


% Simulate Portfolio Returns:
W = [0.3 0.4 0.3];
R_p = R * W';
expected_return = mean(R_p);
disp(expected_return);










