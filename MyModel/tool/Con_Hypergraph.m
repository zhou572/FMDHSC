function H=Con_Hypergraph(X,k,numv,n,flag)
    for v = 1:numv
        X{v}=double(X{v});
        if flag==0
            [X{v}] = data_normalization(X{v}, [], 'mean_std');%mean_std
        end
        [idx, D] = knnsearch(X{v}, X{v}, 'K', k);    
        row_idx = repmat((1:n)', 1, k);   
        gauss_vals = exp(-(D.^2) ./ (2*sum(D.^2,2))); 
        H{v} = sparse(row_idx(:), idx(:), gauss_vals(:), n, n);
        H{v} = H{v}./(sum(H{v},2));
    end
end