clc; clear;

%% Step 1: Input and Output Filenames
inputFile = 'audio.m4a';   % Change to your .m4a file
outputFile = 'converted_voice.wav';  % Name for the output .wav file

%% Step 2: Read the M4A file (only works if your MATLAB supports it)
try
    [audioIn, Fs] = audioread(inputFile);

    % Convert to mono if stereo
    if size(audioIn, 2) == 2
        audioIn = mean(audioIn, 2);
    end

    % Normalize audio
    audioIn = audioIn / max(abs(audioIn));

    % Save to WAV
    audiowrite(outputFile, audioIn, Fs);

    disp(['Conversion complete! Saved as "' outputFile '".']);
catch ME
    disp('Error reading .m4a file. Your MATLAB version might not support it.');
    disp('Consider converting the file using another method like VLC or Audacity.');
    rethrow(ME);
end
