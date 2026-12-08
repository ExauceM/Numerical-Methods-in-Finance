%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Code For Pricing European Option:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Testing Model:
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp(BinomialPrice(100, 100, 5, 20, 6, 2, 'call'));
disp(BinomialPrice(100, 100, 5, 20, 6, 2, 'put'));
disp(BinomialPrice(100, 100, 5, 20, 6, 100, 'call'));
disp(BinomialPrice(100, 100, 5, 20, 6, 100, 'put')); 

% Check Against Black Scholes:
[call, put] = blsprice(100, 100, 0.05, 0.5, 0.20);
disp([call, put]);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Defining The Necessary Local Methods
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Binomial Lattice:
function [output,factor] = BinomialLattice(S, T, sigma, n)

    sigma = sigma/100;
    delta_t = (T/12) * (1/n);
    u = exp(sigma * sqrt(delta_t));
    d = 1/u;
    stockPrices = zeros(n + 1, n + 1);

    for i = 1:(n+1)
        for j = 1:i
            stockPrices(i, j) = S * u^(i - j) * d^(j-1);
        end
    end
    output = stockPrices;
    factor = u;
end

% Payoff Method:
function output = payoff(binomialLattice, K, optionType)
    n = size(binomialLattice, 2);
    payoff_mat = zeros(1, n);

    for i = 1:n
        if strcmp(optionType, 'call')
            payoff_mat(i) = max(binomialLattice(n, i) - K, 0);
        elseif strcmp(optionType, 'put')
            payoff_mat(i) = max(K - binomialLattice(n, i), 0);
        else
            error('optionType must be ''call'' or ''put''');
        end
    end
    output = payoff_mat;
end

% Binomial Pricing Method:
function output = BinomialPrice(S, K, r, sigma, T, n, optionType)

    delta_t = (T/12) / n;
    r = r/100;
    [prices, u] = BinomialLattice(S, T, sigma, n);
    d = 1/u;

    R = exp(r * delta_t);
    p = (R - d) / (u - d);

    values = zeros(n + 1, n + 1);
    values(n + 1, :) = payoff(prices, K, optionType);

    for i = n:-1:1
        for j = 1:i
            up_value   = values(i + 1, j);       
            down_value = values(i + 1, j + 1);   
            values(i, j) = (p * up_value + (1 - p) * down_value) / R;
        end
    end

    output = values(1, 1);   
end
    













