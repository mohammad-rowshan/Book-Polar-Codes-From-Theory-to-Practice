% Finding set M(J)
function M = find_set_M(i_lead,J,n) %Progressively
    M = []; 
    for x=2:length(J)
        A = nchoosek(J,x);
        for y = 1:size(A,1)
            Jj = A(y,:);
            m  = find_set_M1(i_lead,Jj,n);
            if m>0 
                M = [M m];
            end
        end
    end
end

function m = find_set_M1(index,J,n)
    m = 0;
    supp_index = find_supp(index,n);
    supp_zeros = find(dec2bin(bitxor(2^n-1,index),n)-'0'==1);  %complement of supp
    
    Sm_Ti = supp_zeros;
    
    row_sets = J; %nchoosek(J, s);
    valid_set_for_M = true;
    Sm_S = supp_index;
    Sm_T = [];
    for r = row_sets %(row_idx,:)
        supp_r = find_supp(r,n);
        Sm_S = intersect(Sm_S, supp_r);
        if ~isempty(intersect(Sm_T,intersect(Sm_Ti, supp_r))) %distinctness condition
            valid_set_for_M = false; % No need to set M.
            break;
        end
        Sm_T = union(Sm_T,intersect(Sm_Ti, supp_r));
    end
    if valid_set_for_M == true
        Sm = union(Sm_T,Sm_S);
        m = supp2dec(Sm,n);
    end
end