function B_mat = B(N)
    B_mat = eye(2);
    for i=2:log2(N)
        B_mat = R(2^i)*kron(eye(2), B_mat);
    end
end
