function R_mat = R(N)
    matL = zeros(N,N/2);
    matR = zeros(N,N/2);
    for i=1:N/2
        matL(2*i-1,i)=1;
        matR(2*i,i)=1;
    end
    R_mat = [matL matR];
end