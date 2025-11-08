% Orbit of monomial i with at most n varibles
function orbit =  orbit_i(i,n)
    f = find(~(reverse(dec2bin(i,n))-'0'));
    dec = i;
    orbit = [];
    for j = f
        orbit = [orbit dec + 2^(j-1)];
    end
    ff = f;
    for j = f
        %ff(ff==j) = [];
        for k = setdiff([1:j-1],f)
             orbit = [orbit dec + 2^(j-1) - 2^(k-1)];
        end
    end    
end