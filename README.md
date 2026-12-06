# Numerical Methods in Finance

Numerical methods implemented from first principles in MATLAB, each checked against MATLAB's built-in routines or against cases with a known exact answer. The aim is to understand what the standard library functions do internally, and where each method is used in quantitative finance.

## Interpolation and Extrapolation

Estimating values between known data points: the basic tool for reading yield curves and implied volatility surfaces between quoted points.

| Method | Idea | Verified by | Code |
|---|---|---|---|
| Linear interpolation (1D) | Straight line between two neighbouring points, derived by matching gradients | Exact recovery of points on a straight line | [BilinearInterpolation.m](Interpolation%20and%20Extrapolation/BilinearInterpolation.m) |
| Bilinear interpolation (2D) | Linear interpolation along two edges of a grid cell, then once between the edges | Exact on surfaces of the form z = xy, where bilinear interpolation has no error | [BilinearInterpolation.m](Interpolation%20and%20Extrapolation/BilinearInterpolation.m) |
| Polynomial interpolation: Vandermonde | Solve a linear system for the coefficients of the unique polynomial through all points | MATLAB's `vander` and `polyfit` | [PolynomialInterpolation.m](Interpolation%20and%20Extrapolation/PolynomialInterpolation.m) |
| Polynomial interpolation: Lagrange | Weighted sum of the known values, with weights that switch on only at their own point | Matches `polyfit` and `polyval`, since the interpolating polynomial is unique | [PolynomialInterpolation.m](Interpolation%20and%20Extrapolation/PolynomialInterpolation.m) |

**When to use which.** Linear and bilinear interpolation are safe defaults: they never overshoot the data, which matters for prices and volatilities. A single polynomial suits only a few points; with many evenly spaced points it oscillates (Runge's phenomenon). Cubic splines, coming next, give smooth curves without those oscillations.

## Planned

| Topic | Methods | Finance use |
|---|---|---|
| Interpolation | Natural cubic splines | Smooth yield curves |
| Root finding | Bisection, Newton–Raphson | Implied volatility, bond yields |
| Numerical integration | Trapezoidal rule, Simpson's rule | Option prices as expectations |
| Finite differences | Numerical derivatives, PDE schemes | Greeks, Black–Scholes PDE |
| Monte Carlo | Simulation, variance reduction | Path-dependent options |

## Running the code

Open a script in MATLAB and run it. Each script is self-contained, with its local functions at the end of the file.
