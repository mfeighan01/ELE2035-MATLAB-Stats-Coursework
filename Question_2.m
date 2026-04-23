% Question 2

% a) 
% Generate 100,000 realisations of R
M = 2;              % Number of transmit antennas
P = 10;             % Transmit power
Pj = 10;            % Interference power
N = 100000;         % Number of realisations

% Generate h (M x N_realisations matrix)
% Each column is a realisation of the M-antenna channel
h = (randn(M, N) + 1i*randn(M, N)) / sqrt(2);

% Generate g (1 x N_realisations vector)
% This represents the interference channel
g = (randn(1, N) + 1i*randn(1, N)) / sqrt(2);

% ||h||^2 is the sum of squared magnitudes of all antennas in the vector
h_sq_norm = sum(abs(h).^2, 1); 

% |g|^2 is the squared magnitude of the jammer channel
g_sq_mag = abs(g).^2;

% The Achievable Rate R (bit/s/Hz)
R = log2(1 + (P * h_sq_norm) ./ (Pj * g_sq_mag + 1));

% b) Find the mean and variance of the achievable rate R
mean_R = mean(R); % 1.81
var_R = var(R); % 3.86

% c) Plot the CDF of R

% When R == 1, outage should be ~0.27
ecdf(R); % A s-shape slope
xlabel('Rate R (bits/s/Hz)'); ylabel('F_R(r)');
grid on;

% (d) Outage Probability
threshold = 1;
outage_prob = sum(R < threshold) / N; % 0.2765

% e) 
% Consider 4 cases: (M=2, P = 10, Pj = 10); (M=2, P = 10, Pj = 100);
% (M=50, P = 10, Pj = 10); and (M=50, P = 10, Pj = 100)

% Define the cases [M, P, Pj]
cases = [2, 10, 10; 
         2, 10, 100; 
         50, 10, 10; 
         50, 10, 100];

figure; hold on;
colors = ['r', 'g', 'b', 'k'];

for i = 1:size(cases, 1)
    Mi = cases(i,1); Pi = cases(i,2); Pji = cases(i,3);
    
    hi = (randn(Mi, N) + 1i*randn(Mi, N)) / sqrt(2);
    gi = (randn(1, N) + 1i*randn(1, N)) / sqrt(2);
    
    Ri = log2(1 + (Pi * sum(abs(hi).^2, 1)) ./ (Pji * abs(gi).^2 + 1));
    
    % Plot CDF for each case
    [f, x_vals] = ecdf(Ri);
    plot(x_vals, f, colors(i), 'LineWidth', 2);
end

xlabel('Rate R (bits/s/Hz)'); ylabel('F_R(r)');
title('Comparison of CDFs for MISO System');
legend('M=2, Pj=10', 'M=2, Pj=100', 'M=50, Pj=10', 'M=50, Pj=100');
grid on;