clear;
clc;
n = 1024;
w = linspace(-pi, pi, 1024);

% Define poles and zeros of the original LPF
p1 = 0.886*exp(1i*0.2*pi);
p2 = 0.886*exp(1i*0.1*pi);
z1 = exp(1i*0.3*pi);
z2 = exp(1i*0.65*pi);
L = 8;
poles5 = [0.8,  p1, conj(p1), p2, conj(p2)];
zeros5 = [z1, conj(z1), z2, conj(z2)];

% Comb Filter Pole-Zero Expansion
poles_comb = []; 
zeros_comb = [];

for k = 1:length(poles5)
    original_pole = poles5(k);
    mag = abs(original_pole);
    phase = angle(original_pole);
    new_mag = mag^(1/L); 
    
    for n = 0:L-1
        new_phase = phase/8 + (2*pi*n)/L;
        poles_comb = [poles_comb, new_mag * exp(1i*new_phase)];
    end
end

for k = 1:length(zeros5)
    original_zero = zeros5(k);
    mag = abs(original_zero);
    phase = angle(original_zero);
    new_mag = mag^(1/L); 
    
    for n = 0:L-1
        new_phase = phase/8 + (2*pi*n)/L;
        zeros_comb = [zeros_comb, new_mag * exp(1i*new_phase)];
    end
end

% Compute coefficients and frequency response
b = poly(zeros_comb);
a = poly(poles_comb);
h_z = freqz(b, a, w);

figure;

% Pole-Zero Plot
subplot(3,2,1);
zplane(b, a);
title('Figure 1: Comb Filter Pole-Zero Plot (L=8)');
xlabel('Real Part'); ylabel('Imaginary Part');
grid on;

% Magnitude Response (normalized)
mag_h_z = 20*log10(abs(h_z) / max(abs(h_z)));
subplot(3,2,2);
plot(w, mag_h_z, 'LineWidth', 1.2);
title('Figure 2: Normalized Magnitude Response');
xlabel('\omega (rad/sample)'); ylabel('Magnitude (dB)');
grid on;

% Zoomed Magnitude
subplot(3,2,3);
plot(w, mag_h_z, 'LineWidth', 1.2);
xlim([-0.2, 0.2]);
title('Figure 3: Zoomed Magnitude Response');
xlabel('\omega (rad/sample)'); ylabel('Magnitude (dB)');
grid on;

% Phase Response
subplot(3,2,4);
phase = unwrap(angle(h_z));
plot(w, phase, 'LineWidth', 1.2);
title('Figure 4: Phase Response');
xlabel('\omega (rad/sample)'); ylabel('Phase (radians)');
grid on;

% Group Delay
gd = grpdelay(b, a, w);
subplot(3,2,5);
plot(w, gd, 'LineWidth', 1.2);
title('Figure 5: Group Delay');
xlabel('\omega (rad/sample)'); ylabel('Delay (samples)');
grid on;

% Impulse Response
subplot(3,2,6);
h_n = impz(b, a, 700);
N = 0:699;
stem(N, h_n, 'filled');
title('Figure 6: Impulse Response');
xlabel('n'); ylabel('h[n]');
grid on;

% Optional complex ratio analysis (left intact)
% m = [];
% for i = 1:length(h_n)
%     if(imag(h_n(i)) == 0)
%     else
%         m = [m, real(h_n(i)) / imag(h_n(i))];
%     end
% end
% sort(m)
