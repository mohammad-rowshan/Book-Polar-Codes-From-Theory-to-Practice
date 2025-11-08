function G_mat = G(N)
    F2 = [1 0; 1 1];
    F_mat = F2;
    for i=2:log2(N)
        F_mat = kron(F2, F_mat);
    end
    G_mat = B(N)*F_mat;
end