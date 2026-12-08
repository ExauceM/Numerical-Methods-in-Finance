# Numerical Methods in Finance

Numerical methods implemented from first principles in MATLAB, each checked against MATLAB's built-in routines, closed-form results, or cases with a known exact answer. The aim is to understand what the standard library functions do internally, and where each method is used in quantitative finance.

## Interpolation and Extrapolation

Estimating values between known data points: the basic tool for reading yield curves and implied volatility surfaces between quoted points.

| Method | Idea | Verified by | Code |
|---|---|---|---|
| Linear interpolation (1D) | Straight line between two neighbouring points, derived by matching gradients | Exact recovery of points on a straight line | [BilinearInterpolation.m](Interpolation%20and%20Extrapolation/BilinearInterpolation.m) |
| Bilinear interpolation (2D) | Linear interpolation along two edges of a grid cell, then once between the edges | Exact on surfaces of the form z = xy, where bilinear interpolation has no error | [BilinearInterpolation.m](Interpolation%20and%20Extrapolation/BilinearInterpolation.m) |
| Polynomial interpolation: Vandermonde | Solve a linear system for the coefficients of the unique polynomial through all points | MATLAB's `vander` and `polyfit` | [PolynomialInterpolation.m](Interpolation%20and%20Extrapolation/PolynomialInterpolation.m) |
| Polynomial interpolation: Lagrange | Weighted sum of the known values, with weights that switch on only at their own point | Matches `polyfit` and `polyval`, since the interpolating polynomial is unique | [PolynomialInterpolation.m](Interpolation%20and%20Extrapolation/PolynomialInterpolation.m) |

**When to use which.** Linear and bilinear interpolation are safe defaults: they never overshoot the data, which matters for prices and volatilities. A single polynomial suits only a few points; with many evenly spaced points it oscillates (Runge's phenomenon). Cubic splines give smooth curves without those oscillations.

## Binomial Lattices

Option pricing on a recombining Cox–Ross–Rubinstein lattice: the stock moves up by u = e^(σ√Δt) or down by d = 1/u each step, and the option is priced by backward induction under the risk-neutral probability p = (e^(rΔt) − d)/(u − d).

| Method | Idea | Verified by | Code |
|---|---|---|---|
| Stock price lattice | Recombining lattice stored as a lower-triangular matrix; the node after i steps with j down-moves has price S·u^(i−j)·d^j | Middle node returns exactly to S₀ when u·d = 1 | [BinomialTree.m](Binomial%20Lattices/BinomialTree.m) |
| European call and put pricing | Payoffs at expiry, then each node valued as the discounted risk-neutral average of its two children | Matches a hand-calculated two-step example (call 6.25); converges to Black–Scholes as steps increase (call 6.87 at 100 steps vs 6.89); calls and puts satisfy put–call parity | [BinomialPricing.m](Binomial%20Lattices/BinomialPricing.m) |

**Inputs.** `BinomialPrice(S, K, r, sigma, T, n, optionType)` takes the rate and volatility in percent per year, time to expiry in months, the number of steps, and `'call'` or `'put'`.

## Monte Carlo Simulation

Simulating correlated asset returns to estimate portfolio behaviour. Correlation is introduced with the Cholesky decomposition Σ = LLᵀ: independent standard normals Z become correlated returns R = μ + LZ with covariance exactly Σ.

| Method | Idea | Verified by | Code |
|---|---|---|---|
| Correlated multivariate normal returns | Independent normals transformed by the Cholesky factor of a 3-asset covariance matrix; portfolio returns as weighted sums | Simulated portfolio mean matches the exact value w·μ = 0.174; sample covariance of the simulated returns matches Σ | [CorrelatedNormals.m](Monte%20Carlo/CorrelatedNormals.m) |
| Correlated multivariate t returns | Correlated normals stretched by a shared factor √(ν/W), with W ~ χ²(ν), giving fat tails and joint extreme moves across assets; scale matrix set to Σ(ν−2)/ν so the covariance still equals Σ | Same mean and covariance as the normal case, with a heavier tail of portfolio losses | [CorrelatedTDistibution.m](Monte%20Carlo/CorrelatedTDistibution.m) |

**Why both.** The two simulations share the same means and covariance, so any difference between them comes from the shape of the distribution alone. The t-distribution's shared stretch factor produces tail dependence: extreme moves hit all assets at once, as in market crashes, which the normal model understates.

## Planned

| Topic | Methods | Finance use |
|---|---|---|
| Interpolation | Natural cubic splines | Smooth yield curves |
| Binomial lattices | American options (early exercise) | Pricing American puts |
| Root finding | Bisection, Newton–Raphson | Implied volatility, bond yields |
| Numerical integration | Trapezoidal rule, Simpson's rule | Option prices as expectations |
| Finite differences | Numerical derivatives, PDE schemes | Greeks, Black–Scholes PDE |
| Monte Carlo | Option pricing by simulation, variance reduction, Value at Risk | Path-dependent options, portfolio risk |

## Running the code

Open a script in MATLAB and run it. Each script is self-contained, with its own local functions. The scripts use MATLAB R2024a or later, which allows local functions anywhere in a script; on older versions, move the functions to the end of the file.
