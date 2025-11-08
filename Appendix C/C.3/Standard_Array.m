%% Standard Array in Syndrome Decoding
% generator matrix
G=[1 0 0 1 0 1; 
   0 1 0 0 1 1; 
   0 0 1 1 1 0];

% codebook
CodeBook=[]; Info=[];
for u1=0:1
  for u2=0:1
    for u3=0:1
      Info = [Info;[u1,u2,u3]];
      CodeBook=[CodeBook;rem([u1,u2,u3]*G,2)];
end; end; end;

% parity check matrix
H=[G(:,4:6)',eye(3)]

% compute the syndrome for all vectors in F_2^6
X=[];  
for x1=0:1
  for x2=0:1
    for x3=0:1
      for x4=0:1
        for x5=0:1
          for x6=0:1              
           s=rem([x1,x2,x3,x4,x5,x6]*H',2); % syndrome 3 bits
            X=[X;bin2dec(char(s+48)),[x1,x2,x3,x4,x5,x6]];
end; end; end; end; end; end;

% group vectors with the same syndrome
[a idx]=sort(X(:,1)); UU=X(idx,:) 

% arrange the standard array table (latex tabular format)
S_arr= char(UU(:,2:7)+48);
sp=kron(ones(8,1),'&'); sp1 = kron(ones(8,1),'\\');
[S_arr(1:8,:),sp, S_arr(9:16,:),sp, S_arr(17:24,:),sp,S_arr(25:32,:),sp,...
 S_arr(33:40,:),sp,S_arr(41:48,:),sp,S_arr(49:56,:),sp,S_arr(57:64,:),sp1]