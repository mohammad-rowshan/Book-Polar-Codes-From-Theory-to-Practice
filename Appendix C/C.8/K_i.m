% Finding set K_i
function Ki =  K_i(i,I,n)
    f = find((reverse(dec2bin(i,n))-'0')); % 1's
    Ki = [];

    for j = I(find(I>i))
        g = find((reverse(dec2bin(j,n))-'0')); % 1's
        if length(setdiff(g,f)) == 1
             Ki = [Ki j];
        end
    end    
end