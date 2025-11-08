% PPV meta-converse bound - Normal Approximation (NA) for BI-AWGN channel
% O(n^{−2}) approximation of the Polyanskyi-Poor-Verdù (PPV) meta-converse bound for the finite blocklength regime
% T. Erseghe, "Coding in the finite-blocklength regime: Bounds based on Laplace integrals and their asymptotic approximations,” IEEE Trans. Inf. Theory, vol. 62, no. 12, pp. 6854–6883, Dec. 2016.

N=2^9; % Block length
R=0.75; % 106/128; % 0.25; % Code rate
EbN0dB=2:0.2:4;

EbN0=10.^(EbN0dB/10);
SNR=EbN0*2*R; 

Zmin = -9; Zmax = 9; % converges for |z|>4
epsilonNA = [];
epsilonNA1 = [];


h = @(x) log(1+exp(-2*x));
for rho = SNR
    f = @(z) exp(-z.^2/2)/sqrt(2*pi) .* (log2(2) - log2(1+exp(-2*rho-2*sqrt(rho)*z)));
    C = integral(f, Zmin, Zmax);
    g = @(z) exp(-z.^2/2)/sqrt(2*pi) .* (log2(2) - log2(1+exp(-2*rho-2*sqrt(rho)*z))-C).^2;
    V = integral(g, Zmin, Zmax);
    
    omega = rho; s = 0;
    l = 1;
    Hf = @(x) exp(-(x-omega).^2/(2*omega))/sqrt(2*pi*omega) .* exp(-s*h(x)) .* (-h(x)).^l;
    H10 = integral(Hf, Zmin, Zmax);
    C1 = 1 + H10/log(2);
    l = 2;
    Hf = @(x) exp(-(x-omega).^2/(2*omega))/sqrt(2*pi*omega) .* exp(-s*h(x)) .* (-h(x)).^l;
    H20 = integral(Hf, Zmin, Zmax);
    V1 = H20 - H10^2;

    epsilonNA(end+1)=qfunc((C-R+0.5/N*log2(N))./(sqrt(V/N))); % method 1
    epsilonNA1(end+1)=qfunc(((C1-R)/log2(exp(1))+0.5/N*log(N)).*(sqrt(N/V1)));  % method 2 based on
end

figure;
title(['BLER Bounds for (' num2str(N) ',' num2str(N*R) ')']);
xlabel('E_b/N_0 [dB]') 
ylabel('BLER') 
semilogy(EbN0dB,epsilonNA);
hold on;
semilogy(EbN0dB,epsilonNA1);
grid on;
legend('NA','NA1');
