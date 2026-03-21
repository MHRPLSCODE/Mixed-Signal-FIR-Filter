Fs = 1000;          % Sampling frequency
t = 0:1/Fs:1;       % Time vector

signal = sin(2*pi*50*t);      % Desired signal (50 Hz)
noise = 0.5*sin(2*pi*200*t);  % Noise (200 Hz)

x = signal + noise;           % Noisy input
figure;
plot(t,x);
title('Noisy Input Signal');
N = 12;            % Filter order
cutoff = 0.15;     % Normalized cutoff frequency

b = fir1(N, cutoff);
y = filter(b, 1, x);
figure;
plot(t,y);
title('Filtered Output Signal');

scale = 2^15;

x_fixed = round(x * scale);
y_fixed = round(y * scale);

writematrix(x_fixed', 'input_signal.txt');
writematrix(y_fixed', 'expected_output.txt');