clear;clc;
warning off;
restoredefaultpath;
addpath(genpath("../datasets"));
addpath(genpath("../tool"));

datasets = ["3Sources","100Leaves","COIL20","handwritten","HW2sources","MSRC-v5","ORL","ORL_mtv","Two-Moon","Three-Ring"];
betas=[1e-4,1e-3,1e-2,1e-1,1e0];
lambdas=[1e0,1e1,1e2,1e3,1e4];
ks=[3,5,10,15,20];

ksss=[];
all = {"datasets","beta","lambda","k","iter_num","item_num","acc"};
for id=1:10
    name=datasets(id);disp(name);load(name);
    numv = length(X);[n, ~] = size(X{1});class_num = length(unique(Y));
    
    flag=0;
    if id==9||id==10
        flag=1;
    end

    %% Hyperparameters beta, lambda
    H=Con_Hypergraph(X,5,numv,n,flag); % Constructing the Initial Hypergraph
    acc=0;beta_lambdas=zeros(5,5);
    for i=1:5
        for j=1:5
            [F,~]=model(H,betas(i),lambdas(j),20,50,class_num,n,numv);
            [~,idx]=max(F,[],2);
            result = ClusteringMeasure_new(Y, idx);
            if acc<result(1)
                acc=result(1);
                beta1=betas(i);
                lambda1=lambdas(j);
            end
            beta_lambdas(i,j)=result(1)*100;
        end
    end
    savePath = strcat("beta_lambda\", name, "_b_l");
    save(savePath,'beta_lambdas');

    %% Hyperparameters k
    acc=0;kss=[];
    for i=1:5
        H=Con_Hypergraph(X,ks(i),numv,n,flag); % Constructing the Initial Hypergraph
        [F,~]=model(H,beta1,lambda1,20,50,class_num,n,numv);
        [~,idx]=max(F,[],2);
        result = ClusteringMeasure_new(Y, idx);
        if acc<result(1)
            acc=result(1);
            k1=ks(i);
        end
        kss=[kss,result(1)*100];
    end
    ksss=[ksss;kss];

    %% Optimal outer iterations(iter_num), Optimal inner iterations(item_num)
    H=Con_Hypergraph(X,k1,numv,n,flag); % Constructing the Initial Hypergraph
    acc=0;iter_items=zeros(10,10);i=1;
    for iter_num=5:5:50
        j=1;
        for item_num=50:50:500
            [F,~]=model(H,beta1,lambda1,iter_num,item_num,class_num,n,numv);
            [~,idx]=max(F,[],2);
            result = ClusteringMeasure_new(Y, idx);
            if acc<result(1)
                acc=result(1);
                iter_num1=iter_num;
                item_num1=item_num;
            end
            iter_items(i,j)=result(1)*100;j=j+1;
        end
        i=i+1;
    end
    allitem={name,beta1,lambda1,k1,iter_num1,item_num1,acc*100};
    all=[all;allitem];
end
save("k\k",'ksss');
save("all_cs",'all');% Optimal parameter and iteration set


