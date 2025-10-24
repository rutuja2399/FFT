% MATLAB script to read an Excel file

% Specify the filename (make sure the file is in the current folder or provide the full path)
filename = 'ld5m085probdata1.xlsx';

% Read the entire contents of the first sheet
data = readtable(filename);

% Display the first few rows of the data
% disp('Preview of the data:');
% disp(head(data));

% Optional: read a specific sheet or range
% data = readtable(filename, 'Sheet', 'Sheet2');  % specify sheet name
% data = readtable(filename, 'Range', 'A1:C10');  % specify range

% If the Excel file contains only numeric data, you can also use xlsread (older method)
% [num, txt, raw] = xlsread(filename);

% Storing time-series data
time = data{42:93, 2};
pK1 = data{42:93, 7};
%pH1 = data{100:end, 3};
% Finding SPL from acoustic pressure
SPL_K1 = 20*log10(abs(pK1)/2e-05);
%SPL_H1 = 20*log10(abs(pH1)/1e-06);

% Calculate sampling frequency and number of samples
Fs = 1 / mean(diff(time));      % Sampling frequency (Hz)
N = length(pK1);                % Number of samples

% Perform FFT
FFT = fft(pK1);

% Frequency vector
freq = Fs * (0:(N/2)) / N;

% Compute magnitude spectrum (only positive frequencies)
P2 = (abs(FFT/N));              % Two-sided spectrum
P1 = P2(5:N/2+1);             % Single-sided spectrum
P1(2:end-1) = 2*P1(2:end-1);  % Adjust for symmetry
P1(2:end-1) = 20*log10(P1(2:end-1)./2e-05);
plot(freq(5:end), P1);
%xlim([0 2000])
%ylim([100 200])
%xline (100)
%xline (200)
%xline (300)
%xline (400)