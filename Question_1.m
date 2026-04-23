% Question 1

% Load data sets x and y
load('coursework_data_x.mat'); 
load('coursework_data_y.mat'); 

% a) 
mean_X = mean(x); %2.9707
var_X = var(x); % 1.8560
skewness_X = skewness(x); % 8.9269

% b) 
% x data is positively skewed --> graph should have a right-sided tail 
% Handles the PDF maths
figure;
h = histogram(x, 'Normalization', 'pdf');

% Labels etc
title('Empirical PDF of x');
xlabel('Value of x');
ylabel('Probability Density');
grid on;

% c) 
% New figure
figure; 

% Plot Empirical PDF again (from Part b)
histogram(x, 'Normalization', 'pdf', 'FaceColor', [0.8 0.8 0.8], 'EdgeColor', 'none');
% Overlay with graph of another function
hold on;

% Theoretical exponential curve
x_coords = 0:0.1:max(x);
y_theoretical = exppdf(x_coords, mean_X);

% Plot curve
plot(x_coords, y_theoretical, 'r', 'LineWidth', 2);

% Labels etc
title('Comparison: Empirical Data vs. Theoretical Exponential Distribution');
xlabel('Value of x');
ylabel('Probability Density');
legend('Empirical PDF (Data x)', 'Theoretical Exponential PDF');
grid on;

% d)

% Scatter plot of x and y
figure;
scatter(x, y, 'filled');
title('Scatter Plot of x vs. y');
xlabel('Value of x');
ylabel('Value of y');
grid on;

% Covariance and correlation coefficients
cov_xy = cov(x, y); % 8.9277
corr_xy = corrcoef(x, y); % 0.8354
% covariance moves in the same positive direction, y is a noisy x
% pmcc of >0.5 means strong linear correlation between x and y

% Calculate the mean and variance of y to analyse its distribution
mean_Y = mean(y); % 2.9903
var_Y = var(y); % 12.7926
% Since y represents random noise added to x. Analyse the distribution of n.
n = y - x; % Calculate n
mean_n = mean(n); % Mean of n = 0.0195 close to zero inline with gaussian white noise
var_n = var(n); % Variance of n = 3.8643

corr_xn = corrcoef(x, n);
disp(corr_xn); % Returns 2x2 Identity Matrix, meaning x and n are independent

% Plot histogram of n to analyse its distribution
figure;
histogram(n, 'Normalization', 'pdf', 'FaceColor', [0.7 0.7 0.7], 'EdgeColor', 'none');
title('Histogram of n');
xlabel('Value of n');
ylabel('Probability Density');
grid on;
% Plot theoretical normal distribution of n
x_n = linspace(min(n), max(n), 100);
y_normal = normpdf(x_n, mean_n, sqrt(var_n));
% Plot theoretical normal distribution of n
hold on;
plot(x_n, y_normal, 'b', 'LineWidth', 2);
legend('Empirical PDF of n', 'Theoretical Normal PDF');
title('Comparison: Empirical Data vs. Theoretical Normal Distribution of n');
grid on;