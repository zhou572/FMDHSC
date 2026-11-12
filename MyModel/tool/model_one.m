function [F]=model_one(H,lambda,iter_num,class_num,n,numv)
    alpha=ones(1,numv)/numv;    
    A1=0;
    for v = 1:numv
        De{v}=diag(max(sum(H{v}),eps));
        A{v} = H{v}*De{v}^(-1)*H{v}';
        L{v}=speye(n,n)-H{v};
        A1=A1+alpha(v)*H{v};
    end
    rng(0);
    F=rand(n,class_num);
    rng("shuffle");

    for iter=1:iter_num
        % update F
        [F,~] = eigs(A1, class_num, 'largestabs');
        F=real(F);
        FF = F*F';
        % update alpha
        for v = 1:numv
            alpha(v)=exp(-trace(L{v}*FF)/lambda);
        end
        alpha=alpha/sum(alpha);
        A1=0;
        for v = 1:numv
            A1=A1+alpha(v)*H{v};
        end
    end
end
