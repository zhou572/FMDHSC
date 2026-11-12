function new_label = label_map(pre_label, truth)
    K = length(unique(truth));
    cost_mat = zeros(K,K);
    for i = 1:K
        for j = 1:K
            cost_mat(i,j)=sum(truth(pre_label==i)~=j);
        end
    end
    [assignment,~] = matchpairs(cost_mat,100);
    new_label = pre_label;
    for i=1:K
        new_label(pre_label==i) = assignment(i);
    end
end