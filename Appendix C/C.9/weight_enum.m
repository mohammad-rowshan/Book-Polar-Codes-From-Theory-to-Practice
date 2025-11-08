% Closed-form enumeration of codewords of weights w_{min} and 1.5w_{min}
function [w,A_w] = weight_enum(A,n)
    r = max(sum(~(dec2bin(A)-'0'),2));
    Amr = A(find(sum(~(dec2bin(sort(A))-'0'),2)==r))
    Amr_sub = Amr; w=zeros(1,2); A_w=zeros(1,2);  w(1)=2^(n-r); w(2)=1.5*w(1);
    for i = Amr
        f = find(~(reverse(dec2bin(i,n))-'0'));
        A_w(1) = A_w(1) + 2^(r+lambda(f,f));
        Amr_sub(Amr_sub==i) = [];
        for j = Amr_sub
            g = find(~(reverse(dec2bin(j,n))-'0'));
            h = intersect(f,g);
            if length(h)==r-2
                foh = setdiff(f,h); goh = setdiff(g,h);
                alpha = 1*(foh(2)>goh(2) & goh(2)>foh(1)) + 1*(goh(1)>foh(1));
                A_w(2) = A_w(2) + 2^(r+2 + lambda(h,h) + lambda(f,foh) + lambda(g,goh) - alpha);
            end
        end
    end
end
function orbit =  lambda(f,g)
    orbit = 0;
    for i = g
        orbit = orbit + length(setdiff([1:i-1],f));
    end
end