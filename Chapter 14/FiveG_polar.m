function FiveG_polar(linkDir, A, E, L, numFrames, numErrors, SNRdB_set, isEbN0, modul)
    % linkDir : 'UL' for uplink, 'DL' for downlink,
    % A: The number of information bits,
    % E: The length of rate-matcher output,
    % L: List size for SC list decoding,
    % numFrames: Maximum number of frames to transmit for every SNR, ex:1e6
    % numErrors: The number of errors to count for every SNR, ex: 100
    % SNRdB_set: [starting pint: step: end point], ex: [1:0.5:4]
    % isEbN0: Is the SNRdB_set in Eb/N0 or in Es/N0? true or false
    % modul: 'BPSK' or 'QPSK'
    % Example:
    % FiveG_polar('UL', 16, 64, 32, 1e6, 100, [2:0.5:5], true, 'BPSK')

    s = rng(100);       % Seed the RNG for repeatability %100
    bps = 1;                % bits per symbol, 1 for BPSK, 2 for QPSK
    if modul == 'QPSK'
        bps = 2;
    end

    if strcmpi(linkDir,'DL')
        % Downlink scenario (K >= 36, including CRC bits)
        crcLen = 24; %24;      % Number of CRC bits for DL, Section 5.1, [6]
        poly = '24C'; %'24C';     % CRC polynomial
        K = A + crcLen;
        nPC = 0;          % Number of parity check bits, Section 5.3.1.2, [6]
        nMax = 9;         % Maximum value of n, for 2^n, Section 7.3.3, [6]
        iIL = true;       % Interleave input, Section 5.3.1.1, [6]
        iBIL = false;     % Interleave coded bits, Section 5.4.1.3, [6]
    else % 'UL': Uplink scenario
        if A >= 20
            crcLen = 11;
            poly = '11';
            nPC = 0;
        elseif A >= 12
            crcLen = 6;
            poly = '6';
            nPC = 3;
        else
            disp('A is smaller than 12 bits!');
            exit;
        end
        numParities = crcLen + nPC;
        K = A + numParities;
        nMax = 10;
        iIL = false;
        iBIL = true;
    end
    disp(['K = ' num2str(K) ...
              ', crcLen = ' num2str(crcLen) ...
              ', nPC = ' num2str(nPC)])
    
    for snrdB = SNRdB_set
        % Conversion to Es/N0:
        R = K/E;                          % Effective code rate
        %R = A/E;                          % Code rate
        if isEbN0 == true
            noiseVar = 1./(bps*R*10.^(snrdB/10)); % N0
        else
            noiseVar = 1./(10.^(snrdB/10)); % N0
        end
        % Channel
        chan = comm.AWGNChannel('NoiseMethod','Variance','Variance',noiseVar); 

        
        % Error meter
        ber = comm.ErrorRate;
        
        %%
        
        numFerr = 0;
        numBITerr = 0;
        for blck = 1:numFrames
            msg = randi([0 1],K-crcLen,1);   % Generate a random message
            
            msgcrc = nrCRCEncode(msg,poly);   % Attaching CRC
            
            encOut = nrPolarEncode(msgcrc,E,nMax,iIL);   % Polar encoding
            N = length(encOut);
        
            modIn = nrRateMatchPolar(encOut,K,E,iBIL);   % Rate matching
            
            modOut = nrSymbolModulate(modIn,modul);    % Modulation
        
%             disp(['N = ' num2str(N) ...
%                       ', E = ' num2str(length(modIn)) ...
%                       ', Symbols = ' num2str(length(modOut))])

            rSig = chan(modOut);   % Add White Gaussian noise
        
            rxLLR = nrSymbolDemodulate(rSig,modul,noiseVar);   % Soft demodulate
        
            decIn = nrRateRecoverPolar(rxLLR,K,N,iBIL);   % Rate recover
        
            decBits = nrPolarDecode(decIn,K,E,L,nMax,iIL,crcLen);   % Polar decode
            
            numBITerr = numBITerr + biterr(double(decBits(1:A)), msg);   % Compare msg and decoded bits     
            numFerr = numFerr + any(decBits(1:A)~=msg);
    
            % For each SNR point, up to numErrors frame errors or a maximum of numFrames frames, whichever occurred first.
            if numFerr == numErrors
                break;
            end
        end
        
        disp(['BLER: ' num2str(numFerr/blck) ...
              ', BER: ' num2str(numBITerr/(A*blck)) ...
              ', at Eb/N0 = ' num2str(snrdB) ' dB'])
    end
    rng(s);     % Restore RNG
end