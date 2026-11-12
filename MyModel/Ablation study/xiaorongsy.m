clear;clc;
warning off;
% restoredefaultpath;
addpath(genpath("../datasets"));
addpath(genpath("../tool"));

datasets = ["3Sources","100Leaves","COIL20","handwritten","HW2sources","MSRC-v5","ORL","ORL_mtv"];
betas=[1e-2,1e-1,1e-3,1e-3,1e-2,1e-2,1e-1,1e-1];
lambdas=[1e1,1e3,1e0,1e1,1e4,1e1,1e3,1e0];
ks=[5,15,5,5,5,5,5,5];
iter_nums=[20,45,50,20,5,50,20,20];
item_nums=[50,350,100,50,50,450,150,250];

for i=1:8
    name=datasets(i);disp(name);
    load(name);
    class_num = length(unique(Y));
    numv=length(X);[n, ~] = size(X{1});

    flag=0;
    H=Con_Hypergraph(X,ks(i),numv,n,flag); % Constructing the Initial Hypergraph
    
    %% FMDHSC
    [F,~]=model(H,betas(i),lambdas(i),iter_nums(i),item_nums(i),class_num,n,numv);
    [~,idx]=max(F,[],2);
    temp=ClusteringMeasure_new(Y, idx);
    result(i,1) = temp(1)*100;
    
    %% FMHSC
    [F,~]=model_no_update(H,betas(i),lambdas(i),iter_nums(i),item_nums(i),class_num,n,numv);
    [~,idx]=max(F,[],2);
    temp=ClusteringMeasure_new(Y, idx);
    result(i,2) = temp(1)*100;
    
    %% HSC
    F=model_one(H,lambdas(i),iter_nums(i),class_num,n,numv);
    [idx,~]=kmeans(F,class_num,'replicates',30);
    temp=ClusteringMeasure_new(Y, idx);
    result(i,3) = temp(1)*100;
end

x=1:8;
h=bar(x,result);
grid on; 
ax = gca;
ax.XTick = 1:8;
ax.XTickLabel = {"3Sources","100Leaves","COIL20","handwritten","HW2sources","MSRC-v5","ORL","ORL\_mtv"};
set(gca, 'Box', 'off', 'XLim', [0.4, 8.6],'TickDir', 'out'); 

legend_labels = {'FMDHSC', 'FMHSC', 'HSC'};  
lgd=legend(h, legend_labels, 'Location', 'southeast');  

xlabel('Datasets');
ylabel('ACC(%)');

ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
    'YAxisLocation','right','Color','none','XColor','k','YColor','k'); 
set(ax1,'XTick', [],'YTick', [])
