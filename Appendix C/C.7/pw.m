% Polarization weight of a subchannel with index i
function w = pw(i,beta,n)
    k = 0;
    w = 0;
    for j = reverse(dec2bin(i,n))-'0'
        w = w + j * beta^k;
        k = k + 1;
    end
end