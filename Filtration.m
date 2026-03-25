clc; clear; close all;

%% Step 1: Define Filter Specifications
Fs = 16000;       % Target Sampling Frequency (16 kHz for voice)
N = 100;          % FIR Filter Order (Higher for better sharpness)
Fc = [300 7000];  % Band-pass range for speech

%% Step 2: Design FIR & IIR Band-Pass Filters
fir_coeffs = fir1(N, Fc/(Fs/2), 'bandpass', hamming(N+1));     % FIR Band-pass
[b, a] = butter(6, Fc/(Fs/2), 'bandpass');                     % IIR Band-pass (Butterworth)

%% Step 3: Load and Preprocess Voice Recording
[voice_signal, Fs_original] = audioread('converted_voice.wav');  % Replace with your file

% Convert to mono if stereo
if size(voice_signal, 2) == 2
    voice_signal = mean(voice_signal, 2);
end

% Resample if necessary
if Fs_original ~= Fs
    voice_signal = resample(voice_signal, Fs, Fs_original);
end

% Normalize
voice_signal = voice_signal / max(abs(voice_signal));

% Optional Pre-emphasis (boost high frequencies)
pre_emphasis = [1 -0.97];
voice_signal = filter(pre_emphasis, 1, voice_signal);

%% Step 4: Ask User Which Filter to Use
choice = lower(input('Choose filter type (FIR/IIR): ', 's'));

if strcmp(choice, 'fir')
    filtered_voice = filter(fir_coeffs, 1, voice_signal);
    filter_type = 'FIR';
    filename = 'filtered_fir_voice.wav';
elseif strcmp(choice, 'iir')
    filtered_voice = filter(b, a, voice_signal);
    filter_type = 'IIR';
    filename = 'filtered_iir_voice.wav';
else
    error('Invalid choice. Please enter "FIR" or "IIR".');
end

%% Step 5: Compute Removed Noise
removed_noise = voice_signal - filtered_voice;

%% Step 6: Post-processing - Gain & Normalization
filtered_voice = 1.2 * filtered_voice;  % Slight gain boost
filtered_voice = filtered_voice / max(abs(filtered_voice));  % Prevent clipping

%% Step 7: Plot Original, Filtered, and Noise Signals
t = (0:length(voice_signal)-1) / Fs;

figure;
subplot(3,1,1);
plot(t, voice_signal, 'k');
title('Original Voice Signal'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,2);
plot(t, filtered_voice, 'b');
title([filter_type ' Filtered Voice']); xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,3);
plot(t, removed_noise, 'r');
title('Removed Noise'); xlabel('Time (s)'); ylabel('Amplitude');

sgtitle(['Signal Processing using ' filter_type ' Band-Pass Filter']);

%% Step 8: Save Filtered Audio
audiowrite(filename, filtered_voice, Fs);
disp([filter_type ' filtered audio saved as "' filename '".']);
%% Step 9: Export filter coefficients to CSV (for Vivado use)

% Export FIR coefficients
fixed_fir = fi(fir_coeffs, 1, 16, 14);                % Fixed-point (signed, 16 bits, 14 fractional)
csvwrite('fir_coefficients.csv', double(fixed_fir));  % Export as CSV
disp('FIR coefficients exported to "fir_coefficients.csv"');

% Export IIR coefficients
fixed_b = fi(b, 1, 16, 14);               % Numerator (feedforward)
fixed_a = fi(a, 1, 16, 14);               % Denominator (feedback)
csvwrite('iir_b.csv', double(fixed_b));   % Export numerator
csvwrite('iir_a.csv', double(fixed_a));   % Export denominator
disp('IIR coefficients exported to "iir_b.csv" and "iir_a.csv"');
