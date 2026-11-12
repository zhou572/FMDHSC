clear;
clc;

names = ["3Sources_b_l","100Leaves_b_l","COIL20_b_l","handwritten_b_l","HW2sources_b_l","MSRC-v5_b_l","ORL_b_l","ORL_mtv_b_l"];

i=1; % select datasets
load(names(i)+".mat");

h=bar3(beta_lambdas);
ax = gca;
ax.XTickLabel = {1, 10, 100, 1000, 10000};
ax.YTickLabel = {0.0001, 0.001, 0.01, 0.1, 1};


for r = 1:5   
    for c = 1:5  
        text(c, r, beta_lambdas(r,c), sprintf('%.2f', beta_lambdas(r,c)), ...
             'HorizontalAlignment', 'center', ...  
             'VerticalAlignment', 'bottom', ...     
             'FontSize', 6);
    end
end

xlabel('\lambda','HorizontalAlignment', 'center', 'Position', [3, 7, 0], 'FontSize', 15);
ylabel('\beta','HorizontalAlignment', 'center', 'Position', [-0.3, 3, 0], 'FontSize', 15);
zlabel('ACC(%)');

  