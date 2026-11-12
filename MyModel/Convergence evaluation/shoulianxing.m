clear;clc;
warning off;
% restoredefaultpath;
addpath(genpath("../datasets"));
addpath(genpath("../tool"));

datasets = ["3Sources","100Leaves","COIL20","handwritten","HW2sources","MSRC-v5","ORL","ORL_mtv"];
betas=[1e-1,1e0,1e-1,1e-2,1e-2,1e-1,1e-1,1e-1];
lambdas=[1e1,1e3,1e0,1e1,1e4,1e1,1e3,1e0];
ks=[5,15,5,5,5,5,5,5];

for i=1:8
    name=datasets(i);disp(name);
    load(name);
    class_num = length(unique(Y));
    numv=length(X);[n, ~] = size(X{1});

    flag=0;
    H=Con_Hypergraph(X,ks(i),numv,n,flag); % Constructing the Initial Hypergraph
    
    [~,~,~,obj]=model(H,betas(i),lambdas(i),100,50,class_num,n,numv);
    
    x=1:100;
    plot(x, obj, 'b-o', 'LineWidth', 1, 'MarkerSize',4, 'MarkerFaceColor', 'b'); 
    
    set(gca, 'Box', 'off', 'XLim', [0, 101],'TickDir', 'out'); 
    
    xlabel('Number of Iterations'); 
    ylabel('Objective Value');     
    
    ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
        'YAxisLocation','right','Color','none','XColor','k','YColor','k');  
    set(ax1,'XTick', [],'YTick', []); 
    savefig(strcat(name,"_shoulian"));
    close;
end