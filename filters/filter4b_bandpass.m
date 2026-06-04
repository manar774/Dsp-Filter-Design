clc;
clear;
n = 1024;
w = linspace(-pi, pi, 1024);

% Define poles and zeros
p1 = 0.886*exp(1i*0.2*pi);
p2 = 0.886*exp(1i*0.1*pi);
z1 = exp(1i*0.3*pi);
z2 = exp(1i*0.65*pi);
poles = [0.8, p1, conj(p1), p2, conj(p2)];
zeros = [z1, conj(z1), z2, conj(z2)];

% Rotate by pi/2 to shift center to pi/2
rot = exp(1i * pi/2);
p_rot = poles * rot;
z_rot = zeros * rot;

% Include conjugates to force real coefficients
p_final = [p_rot, conj(p_rot)];
z_final = [z_rot, conj(z_rot)];

% Generate real filter coefficients
a = real(poly(p_final));
b = real(poly(z_final));

figure;

% Pole-Zero Plot
subplot(3,2,1);
zplane(b,a);
title('Figure 1: Pole-Zero Plot');
xlabel('Real Part'); ylabel('Imaginary Part');
grid on;

% Frequency Response (Magnitude) - Normalized
h_z = freqz(b,a,w);
mag_h_z = 20*log10(abs(h_z) / max(abs(h_z)));  % Normalize to 0 dB

subplot(3,2,2);
plot(w, mag_h_z, 'LineWidth',1.2);
title('Figure 2: Magnitude Response');
xlabel('\omega (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

% Zoomed Magnitude
subplot(3,2,3);
w_for_mag = linspace(-2*pi, 2*pi, 1024);
h_zoom = freqz(b,a,w_for_mag);
mag_h_zoom = 20*log10(abs(h_zoom)/max(abs(h_zoom)));  % Normalize zoom plot
plot(w_for_mag, mag_h_zoom, 'LineWidth',1.2);
xlim([1.1 2.05]);
title('Figure 3: Zoomed Magnitude Response');
xlabel('\omega (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

% Phase Response
subplot(3,2,4);
phase = unwrap(angle(h_z));
plot(w, phase, 'LineWidth',1.2);
title('Figure 4: Phase Response');
xlabel('\omega (rad/sample)');
ylabel('Phase (radians)');
grid on;

% Group Delay
gd = grpdelay(b,a,w);
subplot(3,2,5);
plot(w, gd, 'LineWidth',1.2);
title('Figure 5: Group Delay');
xlabel('\omega (rad/sample)');
ylabel('Delay (samples)');
grid on;

% Impulse Response
h_n = impz(b,a,20);
subplot(3,2,6);
N = 0:19;
stem(N, h_n, 'filled');
title('Figure 6: Impulse Response');
xlabel('n (samples)');
ylabel('Amplitude');
grid on;
