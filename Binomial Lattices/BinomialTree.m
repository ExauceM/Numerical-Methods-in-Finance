%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Code For A Binomial Lattice
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function output = BinomialLattice(S, T, sigma, n)
    % Necessary Conversions:
    sigma = sigma/100;
    delta_t = (T/12) * (1/n);

    % Useful Variables:
    u = exp(sigma * sqrt(delta_t));
    d = 1/u;

    % Create the Lattice Matrix:
    stockPrices = zeros(n + 1, n + 1);

    % Create The Lattice:
    for i = 1:(n+1)
        for j = 1:i
            stockPrices(i, j) = S * u^(i - j) * d^(j-1);
        end
    end
    output = stockPrices;
end

disp(BinomialLattice(100, 6, 20, 2));



















