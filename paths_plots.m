%% Optimization Path Visualization
clear; clc; close all;

%% 1. VISUALIZATION FOR Generalization of the brown function 1 MNM ---
load('brown_paths_MNM.mat');
paths = {path_x1, path_x2, path_x3, path_x4, path_x5, path_x_bar};
labels = {'Path x1', 'Path x2', 'Path x3', 'Path x4', 'Path x5', 'Path x_bar'};
colors = lines(length(paths));

figure('Name', 'Generalized Brown Multi-Path', 'Position', [100, 100, 800, 600]);

% Define range based on your data (adjust these limits as needed)
[X, Y] = meshgrid(linspace(-2, 5, 200), linspace(-2, 5, 200));
Z_brown = ((X - 3).^2)./1000 - (X - Y) + exp(20.*(X - Y)) + (X - 3).^2;

% Plot Contours
contour(X, Y, log(Z_brown), 75, 'LineWidth', 0.001); 
hold on; colormap gray; % Gray contours make paths stand out

% Loop through paths and plot
for i = 1:length(paths)
    current_path = paths{i};
    plot(current_path(1,:), current_path(2,:), '--o', ...
        'Color', colors(i,:), 'LineWidth', 0.5, 'MarkerSize', 3, ...
        'MarkerFaceColor', colors(i,:), 'DisplayName', labels{i});
    
    % Mark Start and End for each
    plot(current_path(1,1), current_path(2,1), 's', 'Color', colors(i,:), 'MarkerSize', 8, "DisplayName", "start point"); 
    plot(current_path(1,end), current_path(2,end), 'p', 'Color', colors(i,:), 'MarkerSize', 10, "DisplayName", "Ending point");
end

title('Optimization Paths on Generalized Brown Function');
xlabel('x_1'); ylabel('x_2');
legend('Location', 'northeastoutside');
axis tight;

exportgraphics(gcf, 'brown_MNM.pdf', 'ContentType', 'vector')

%% 2. VISUALIZATION FOR Generalization of the brown function 1 TNM ---
load('brown_paths_TNM.mat');
paths = {path_x1, path_x2, path_x3, path_x4, path_x5, path_x_bar};
labels = {'Path x1', 'Path x2', 'Path x3', 'Path x4', 'Path x5', 'Path x_bar'};
colors = lines(length(paths));

figure('Name', 'Generalized Brown Multi-Path', 'Position', [100, 100, 800, 600]);

% Define range based on your data (adjust these limits as needed)
[X, Y] = meshgrid(linspace(-2, 5, 200), linspace(-2, 5, 200));
Z_brown = ((X - 3).^2)./1000 - (X - Y) + exp(20.*(X - Y)) + (X - 3).^2;

% Plot Contours
contour(X, Y, log(Z_brown), 75, 'LineWidth', 0.001); 
hold on; colormap gray; % Gray contours make paths stand out

% Loop through paths and plot
for i = 1:length(paths)
    current_path = paths{i};
    plot(current_path(1,:), current_path(2,:), '--o', ...
        'Color', colors(i,:), 'LineWidth', 0.1, 'MarkerSize', 3, ...
        'MarkerFaceColor', colors(i,:), 'DisplayName', labels{i});
    
    % Mark Start and End for each
    plot(current_path(1,1), current_path(2,1), 's', 'Color', colors(i,:), 'MarkerSize', 8, "DisplayName", "start point"); 
    plot(current_path(1,end), current_path(2,end), 'p', 'Color', colors(i,:), 'MarkerSize', 10, "DisplayName", "Ending point");
end

title('Optimization Paths on Generalized Brown Function');
xlabel('x_1'); ylabel('x_2');
legend('Location', 'northeastoutside');
grid on; axis tight;

exportgraphics(gcf, 'brown_TNM.pdf', 'ContentType', 'vector')


%% --- 3. VISUALIZATION FOR DISCRETE BOUNDARY VALUE (DBV) MNM ---
load('discrete_paths_MNM.mat')
paths = {path_x1, path_x2, path_x3, path_x4, path_x5, path_x_bar};
labels = {'Path x1', 'Path x2', 'Path x3', 'Path x4', 'Path x5', 'Path x_bar'};
colors = lines(length(paths));
figure('Name', 'DBV Multi-Path', 'Position', [150, 150, 800, 600]);

% Define range (DBV often centers around smaller values or zero)
[X_dbv, Y_dbv] = meshgrid(linspace(-1.5, 1.5, 200), linspace(-1.5, 1.5, 200));
Z_dbv = dbv_calc(X_dbv, Y_dbv);

contour(X_dbv, Y_dbv, Z_dbv, 40); 
hold on;

for i = 1:length(paths)
    current_path = paths{i};
    plot(current_path(1,:), current_path(2,:), '--o', ...
        'Color', colors(i,:), 'LineWidth', 0.5, 'MarkerSize', 3, ...
        'MarkerFaceColor', colors(i,:), 'DisplayName', labels{i});
    
    % Mark Start and End for each
    plot(current_path(1,1), current_path(2,1), 's', 'Color', colors(i,:), 'MarkerSize', 8, "DisplayName", "start point"); 
    plot(current_path(1,end), current_path(2,end), 'p', 'Color', colors(i,:), 'MarkerSize', 10, "DisplayName", "Ending point");
end


title('Optimization Paths on Discrete Boundary Value Function');
xlabel('x_1'); ylabel('x_2');
legend('Location', 'northeastoutside');
grid on;


exportgraphics(gcf, 'dbv_MNM.pdf', 'ContentType', 'vector')

%% --- 4. VISUALIZATION FOR DISCRETE BOUNDARY VALUE (DBV) TNM---
load('discrete_paths_TNM.mat')
paths = {path_x1, path_x2, path_x3, path_x4, path_x5, path_x_bar};
labels = {'Path x1', 'Path x2', 'Path x3', 'Path x4', 'Path x5', 'Path x_bar'};
colors = lines(length(paths));
figure('Name', 'DBV Multi-Path', 'Position', [150, 150, 800, 600]);

% Define range (DBV often centers around smaller values or zero)
[X_dbv, Y_dbv] = meshgrid(linspace(-1.5, 1.5, 200), linspace(-1.5, 1.5, 200));
Z_dbv = dbv_calc(X_dbv, Y_dbv);

contour(X_dbv, Y_dbv, Z_dbv, 40); 
hold on;

for i = 1:length(paths)
    current_path = paths{i};
    plot(current_path(1,:), current_path(2,:), '--o', ...
        'Color', colors(i,:), 'LineWidth', 0.5, 'MarkerSize', 3, ...
        'MarkerFaceColor', colors(i,:), 'DisplayName', labels{i});
    
    % Mark Start and End for each
    plot(current_path(1,1), current_path(2,1), 's', 'Color', colors(i,:), 'MarkerSize', 8, "DisplayName", "start point"); 
    plot(current_path(1,end), current_path(2,end), 'p', 'Color', colors(i,:), 'MarkerSize', 10, "DisplayName", "Ending point");
end


title('Optimization Paths on Discrete Boundary Value Function');
xlabel('x_1'); ylabel('x_2');
legend('Location', 'northeastoutside');
grid on;
exportgraphics(gcf, 'dbv_MNM.pdf', 'ContentType', 'vector')

% Helper function for DBV (n=2, h=1/3)
function f = dbv_calc(x1, x2)
    h = 1/3;
    term1 = (2*x1 - 0 - x2 + (h^2/2)*(x1 + 1*h + 1).^3).^2;
    term2 = (2*x2 - x1 - 0 + (h^2/2)*(x2 + 2*h + 1).^3).^2;
    f = term1 + term2;
end
