function [F,alpha,A1,obj]=model(H,beta,lambda,iter_num,item_num,class_num,n,numv)
    alpha=ones(1,numv)/numv;
    A1=0;
    for v = 1:numv
        De{v}=diag(max(sum(H{v}),eps));
        A{v} = H{v}*De{v}^(-1)*H{v}';
        L{v}=eye(n)-A{v};
        A1=A1+alpha(v)*A{v};
    end
    rng(0);
    F=rand(n,class_num);
    rng("shuffle");
    obj = zeros(1);
    for iter=1:iter_num
        % update F
        for tt=1:item_num
            F = F.*((A1*F+beta*F)./(F+beta*F*(F'*F)+eps));
            F = F./sum(F,2);
        end
        FF = F*F';
        % update H
        for v = 1:numv
            temp1 = H{v}*(De{v}^(-1));
            temp2 = FF*temp1;
            H{v}=H{v}.*(temp2./(repmat(diag(temp1'*temp2)',n,1)+eps));
            H{v}=H{v}./sum(H{v},2);
            De{v}=diag(max(sum(H{v}),eps));
            A{v} = H{v}*De{v}^(-1)*H{v}';
            L{v}=speye(n,n)-A{v};
        end
        % update alpha
        for v = 1:numv
            alpha(v)=exp(-trace(L{v}*FF)/lambda);
        end
        alpha=alpha/sum(alpha);

        A1=0;
        for v = 1:numv
            A1=A1+alpha(v)*A{v};
        end
        obj(iter)=trace((eye(n)-A1)*FF);
    end 
end