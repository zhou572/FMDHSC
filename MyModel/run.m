clear;clc;
warning off;
% restoredefaultpath;
addpath(genpath("./datasets"));
addpath(genpath("./tool"));

datasets = ["3Sources","100Leaves","COIL20","handwritten","HW2sources","MSRC-v5","ORL","ORL_mtv","Two-Moon","Three-Ring"];
betas=[1e-2,1e-1,1e-3,1e-3,1e-2,1e-2,1e-1,1e-1,1e-4,1e-4]; % hyper-parameters beta
lambdas=[1e1,1e3,1e0,1e1,1e4,1e1,1e3,1e0,1e0,1e0]; % hyper-parameters lambda
ks=[5,15,5,5,5,5,5,5,5,5]; % hyper-parameters k
iter_nums=[20,45,50,20,5,50,20,20,20,20]; % outer loop (optimal iterations)
item_nums=[50,350,100,50,50,450,150,250,100,100]; %inner loop (optimal iterations)

i=1; % select datasets
dataname=datasets(i);disp(dataname);
load(dataname);
class_num = length(unique(Y));
numv = length(X);[n, ~] = size(X{1});

flag=0;
if i==9||i==10
    flag=1;
end
H=Con_Hypergraph(X,ks(i),numv,n,flag); % Constructing the Initial Hypergraph
for ii=1:10 % 10 runs
    [F,~]=model(H,betas(i),lambdas(i),iter_nums(i),item_nums(i),class_num,n,numv);
    [~,idx]=max(F,[],2);
    result(ii,:) = ClusteringMeasure_new(Y, idx)*100;
end
FMDHSC=strcat(compose("%.2f", mean(result)),"±",compose("%.2f", std(result))); % mean ± std
disp(FMDHSC);





