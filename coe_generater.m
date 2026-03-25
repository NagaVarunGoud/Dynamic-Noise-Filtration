clc; clear; close all;

%% Step 1: Define Filter Specifications
Fs = 16000;       % Sampling Frequency (16 kHz for voice)
N = 100;          % FIR Filter Order
Fc = [300 7000];  % Band-pass range for speech

%% Step 2: Design FIR Band-Pass Filter
fir_coeffs = fir1(N, Fc/(Fs/2), 'bandpass', hamming(N+1));  % Floating-point

% Optional: View Frequency Response
fvtool(fir_coeffs, 1);

%% Step 3: Convert FIR Coefficients to Fixed-Point Q1.15 Format
scale_factor = 2^15;                        % Q1.15 scaling
fixed_coeffs = round(fir_coeffs * scale_factor);  % Scale and round to integers

% Limit values to 16-bit signed range [-32768, 32767]
fixed_coeffs = max(min(fixed_coeffs, 32767), -32768);

%% Step 4: Generate .coe File for Vivado
coe_filename = 'fixed_fir_filter.coe';
fileID = fopen(coe_filename, 'w');

fprintf(fileID, 'radix=10;\n');
fprintf(fileID, 'coefdata=\n');

for i = 1:length(fixed_coeffs)
    if i ~= length(fixed_coeffs)
        fprintf(fileID, '%d,\n', fixed_coeffs(i));
    else
        fprintf(fileID, '%d;\n', fixed_coeffs(i));  % End with semicolon
    end
end

fclose(fileID);
disp(['✅ COE file created successfully: ', coe_filename]);
