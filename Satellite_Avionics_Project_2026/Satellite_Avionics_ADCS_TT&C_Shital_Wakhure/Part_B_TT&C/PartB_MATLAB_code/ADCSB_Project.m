
clc;
clear;
close all;

%% PART B: SATELLITE COMMUNICATION SYSTEM
% MATLAB Transmitter and Receiver Simulation

%% 1. INPUT MESSAGE GENERATION

% Generate random binary information
N = 400;

data = randi([0 1], N, 1);

figure;
stairs(data(1:50), 'LineWidth', 1.5);
xlabel('Bit Index');
ylabel('Binary Value');
title('Original Input Binary Data');
grid on;

%% 2. TRANSMITTER LOW-PASS FILTER

% Convert binary data into bipolar format
bipolar_data = 2*data - 1;

% Moving average low-pass filter
filter_order = 3;
b = ones(1, filter_order)/filter_order;

filtered_data = filter(b, 1, bipolar_data);

figure;
plot(bipolar_data(1:50), 'LineWidth', 1);
hold on;
plot(filtered_data(1:50), 'LineWidth', 1.5);
xlabel('Sample Index');
ylabel('Amplitude');
title('Transmitter Low-Pass Filtering');
legend('Original Signal', 'Filtered Signal');
grid on;

%% 3. HAMMING (7,4) ENCODER

% Pad data to a multiple of 4
remainder = mod(length(data), 4);

if remainder ~= 0
    data = [data; zeros(4-remainder,1)];
end

% Reshape into groups of 4 bits
data_blocks = reshape(data, 4, []).';

% Hamming (7,4) encoding
encoded_data = zeros(size(data_blocks,1), 7);

for k = 1:size(data_blocks,1)

    d1 = data_blocks(k,1);
    d2 = data_blocks(k,2);
    d3 = data_blocks(k,3);
    d4 = data_blocks(k,4);

    p1 = mod(d1+d2+d4,2);
    p2 = mod(d1+d3+d4,2);
    p3 = mod(d2+d3+d4,2);

    encoded_data(k,:) = ...
        [p1 p2 d1 p3 d2 d3 d4];

end

% Convert encoded matrix into serial stream
encoded_bits = reshape(encoded_data.', [], 1);

%% 4. BPSK MODULATION

% Map binary 0 to +1 and binary 1 to -1
bpsk_signal = 1 - 2*encoded_bits;

figure;
stem(bpsk_signal(1:70), 'filled');
xlabel('Symbol Index');
ylabel('Amplitude');
title('BPSK Modulated Signal');
grid on;

%% 5. AWGN CHANNEL

EbN0_dB = 6;

% Approximate channel noise variance for this coded BPSK signal
code_rate = 4/7;
EbN0 = 10^(EbN0_dB/10);
noise_variance = 1/(2*code_rate*EbN0);

noise = sqrt(noise_variance)*randn(size(bpsk_signal));

received_signal = bpsk_signal + noise;

figure;
plot(received_signal(1:70), 'LineWidth', 1.2);
xlabel('Symbol Index');
ylabel('Amplitude');
title('Received Signal with AWGN Noise');
grid on;

%% 6. RECEIVER MATCHED FILTER

% Apply matched filter (single-symbol rectangular pulse)
matched_filter = 1;

filtered_received = filter(matched_filter, 1, received_signal);

%% 7. BPSK DEMODULATION

% Recover encoded binary bits
demodulated_bits = filtered_received < 0;

figure;
stairs(demodulated_bits(1:70), 'LineWidth', 1.5);
xlabel('Bit Index');
ylabel('Binary Value');
title('Demodulated Binary Data');
grid on;

%% 8. HAMMING (7,4) DECODER

received_blocks = reshape(demodulated_bits, 7, []).';

decoded_data = zeros(size(received_blocks,1), 4);

for k = 1:size(received_blocks,1)

    r = received_blocks(k,:);

    % Calculate syndrome bits
    s1 = mod(r(1)+r(3)+r(5)+r(7),2);
    s2 = mod(r(2)+r(3)+r(6)+r(7),2);
    s3 = mod(r(4)+r(5)+r(6)+r(7),2);

    syndrome = s1 + 2*s2 + 4*s3;

    % Correct single-bit error
    if syndrome ~= 0
        r(syndrome) = 1-r(syndrome);
    end

    % Extract original information bits
    decoded_data(k,:) = r([3 5 6 7]);

end

% Convert decoded matrix into serial stream
recovered_data = reshape(decoded_data.', [], 1);

% Remove padding
recovered_data = recovered_data(1:N);

%% 9. COMPARE TRANSMITTED AND RECEIVED DATA

figure;
subplot(2,1,1);
stairs(data(1:50), 'LineWidth', 1.5);
title('Original Transmitted Data');
ylabel('Bit Value');
grid on;

subplot(2,1,2);
stairs(recovered_data(1:50), 'LineWidth', 1.5);
title('Recovered Received Data');
xlabel('Bit Index');
ylabel('Bit Value');
grid on;

%% 10. BIT ERROR RATE CALCULATION

errors = sum(data(1:N) ~= recovered_data);

BER = errors/N;

fprintf('\n----- COMMUNICATION SYSTEM RESULTS -----\n');
fprintf('Total transmitted bits: %d\n', N);
fprintf('Total bit errors: %d\n', errors);
fprintf('Bit Error Rate (BER): %.6f\n', BER);
fprintf('Successful bit recovery: %.2f%%\n', (1-BER)*100);

%% STEP 5: BER PERFORMANCE ANALYSIS

clc;

BER_N = 40000;             % Number of information bits
testData = randi([0 1], BER_N, 1);

% Hamming (7,4) encoding
testBlocks = reshape(testData, 4, []).';
testEncoded = zeros(size(testBlocks,1), 7);

for k = 1:size(testBlocks,1)

    d1 = testBlocks(k,1);
    d2 = testBlocks(k,2);
    d3 = testBlocks(k,3);
    d4 = testBlocks(k,4);

    p1 = mod(d1+d2+d4,2);
    p2 = mod(d1+d3+d4,2);
    p3 = mod(d2+d3+d4,2);

    testEncoded(k,:) = [p1 p2 d1 p3 d2 d3 d4];

end

encodedStream = reshape(testEncoded.', [], 1);

% BPSK modulation
txSignal = 1 - 2*encodedStream;

% Test different Eb/N0 values
EbN0_dB = 0:2:12;
BER_values = zeros(size(EbN0_dB));

codeRate = 4/7;

for n = 1:length(EbN0_dB)

    EbN0 = 10^(EbN0_dB(n)/10);

    % AWGN noise
    noiseVariance = 1/(2*codeRate*EbN0);
    noise = sqrt(noiseVariance)*randn(size(txSignal));

    rxSignal = txSignal + noise;

    % BPSK demodulation
    rxBits = double(rxSignal < 0);

    % Hamming (7,4) decoding
    rxBlocks = reshape(rxBits, 7, []).';
    decodedBlocks = zeros(size(rxBlocks,1), 4);

    for k = 1:size(rxBlocks,1)

        r = rxBlocks(k,:);

        s1 = mod(r(1)+r(3)+r(5)+r(7),2);
        s2 = mod(r(2)+r(3)+r(6)+r(7),2);
        s3 = mod(r(4)+r(5)+r(6)+r(7),2);

        syndrome = s1 + 2*s2 + 4*s3;

        if syndrome ~= 0
            r(syndrome) = 1-r(syndrome);
        end

        decodedBlocks(k,:) = r([3 5 6 7]);

    end

    recoveredBits = reshape(decodedBlocks.', [], 1);

    % Calculate BER
    errors = sum(testData ~= recoveredBits);
    BER_values(n) = errors/BER_N;

    fprintf('Eb/N0 = %2d dB | Errors = %d | BER = %.6g\n', ...
        EbN0_dB(n), errors, BER_values(n));

end

%% BER GRAPH

% Display zero-error measurements at a finite plotting floor
plotBER = BER_values;
plotBER(plotBER == 0) = 0.5/BER_N;

figure;

semilogy(EbN0_dB, plotBER, '-o', ...
    'LineWidth', 1.8, 'MarkerSize', 7);

xlabel('E_b/N_0 (dB)');
ylabel('Bit Error Rate (BER)');
title('BER Performance of Hamming-Coded BPSK System');
grid on;

legend('Simulated BER', 'Location', 'southwest');

%% SAVE BER RESULTS

BER_Results = table(EbN0_dB.', BER_values.', ...
    'VariableNames', {'EbN0_dB','BER'});

writetable(BER_Results, 'BER_Performance_Results.csv');

saveas(gcf, 'BER_Performance_Graph.png');
