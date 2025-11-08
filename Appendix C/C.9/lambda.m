% Finding cardinality of lambda_f(g)
function orbit =  lambda(f,g)
    orbit = 0;
    for i = g
        orbit = orbit + length(setdiff([1:i-1],f));
    end
end