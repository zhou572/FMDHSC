function [F,alpha,A1]=model_no_update(H,beta,lambda,iter_num,item_num,class_num,n,numv)
    alpha=ones(1,numv)/numv;
    A1=0;
    for v = 1:numv
        De{v}=diag(max(sum(H{v}),eps));
        A{v} = H{v}*De{v}^(-1)*H{v}';
        L{v}=speye(n,n)-A{v};
        A1=A1+alpha(v)*A{v};
    end
    rng(0);
    F=rand(n,class_num);
    rng("shuffle");
    
    for iter=1:iter_num
        % update F
        for tt=1:item_num
            F = F.*((A1*F+beta*F)./(F+beta*F*(F'*F)+eps));
            F = F./sum(F,2);
        end
        FF = F*F';
        % update alpha
        for v = 1:numv
            alpha(v)=exp(-trace(L{v}*FF)/lambda);
        end
        alpha=alpha/sum(alpha);

        A1=0;
        for v = 1:numv
            A1=A1+alpha(v)*A{v};
        end
    end
end
