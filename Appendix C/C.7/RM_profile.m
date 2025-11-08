% RM rate-profile for the code (r,m)
function I =  RM_profile(r,m)
    N=[0:2^m-1];
    I = [];
     for order = 0: r
        I = [I N(find(sum(~(dec2bin(N)-'0'),2)==order))];
     end
     I = sort(I)';
end