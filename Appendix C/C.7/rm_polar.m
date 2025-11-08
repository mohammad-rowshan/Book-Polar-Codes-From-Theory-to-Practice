function [I] = rm_polar(m,K)
    N=[0:2^m-1];
    I = []; Ir = zeros();
    Kp = 0; j = 0;
    while Kp + nchoosek(m,j) < K
        Kp = Kp + nchoosek(m,j);
        r = j; j = j+1;
    end
    for order = 0: r
        I = [I N(find(sum(~(dec2bin(N)-'0'),2)==order))]; % '0's represents variables corresponding to monomial
    end
    Ir = N(find(sum(~(dec2bin(N)-'0'),2)==r+1)); % '0's represents variables corresponding to monomial
    Ir_contrib = []; 
    for i = Ir %[1:length(Ir)]
        f = find(~(reverse(dec2bin(i,m))-'0'));
        Ir_contrib = [Ir_contrib, r+1+lambda(f,f)];
    end
    Ir = sortrows([Ir' Ir_contrib'],2);
    I = [I Ir(1:K-Kp,1)'];
    I = sort(I')';
end
function orbit =  lambda(f,g)
    orbit = 0;
    for i = g
        orbit = orbit + length(setdiff([1:i-1],f));
    end
end