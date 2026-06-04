clc;
clear;
n = 1024;
w = linspace(-pi, pi, 1024);

% =========================================================================
% % r_vals=0.7 : 0.01:0.99;
% % min_rip = 1000;
% % best_r = 50;
% % for r = r_vals
% %     p = r*exp(j*0.2*pi);
% %     poles=[0.6 ,  p, conj(p)];
% %     zeros=[exp(j*0.3*pi) , exp(-1*j*0.3*pi)];
% %     a = poly(poles);
% %     b = poly(zeros);
% %     h_z=freqz(b,a,n/2);
% %     mag_h_z=20*log10(abs(h_z));
% %     mag_h_z_to_plot=[flip(mag_h_z);mag_h_z];
% %     idx_pass = abs(w) <= 0.2*pi;
% %     ripple = max(mag_h_z_to_plot(idx_pass)) - min(mag_h_z_to_plot(idx_pass));
% %     if ripple < 1 && ripple < min_rip
% %         min_rip = ripple;
% %         best_r = r;
% %     end
% % end

% Best r already chosen
p = 0.886*exp(1i*0.2*pi);
poles = [0.6, p, conj(p)];
zeros = [exp(1i*0.3*pi), exp(-1i*0.3*pi)];
a = poly(poles);
b = poly(zeros);

figure;

% Pole-Zero Plot
subplot(3,2,1);
zplane(b,a);
title('Figure 1: Pole-Zero Plot');
xlabel('Real Part');
ylabel('Imaginary Part');
grid on;

% Frequency Response (Magnitude) - Normalized
h_z = freqz(b,a,w);
mag_h_z = 20*log10(abs(h_z) / max(abs(h_z))); % Normalize to 0 dB

subplot(3,2,2);
plot(w,mag_h_z, 'LineWidth', 1.2);
title('Figure 2: Magnitude Response');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

% Passband Magnitude Response Zoom
subplot(3,2,3);
plot(w,mag_h_z, 'LineWidth', 1.2);
xlim([-0.2*pi,0.2*pi]);
title('Figure 3: Passband Magnitude Response');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

% Ripple calculation
idx_pass = abs(w) <= 0.56;
ripple = max(mag_h_z(idx_pass)) - min(mag_h_z(idx_pass));
fprintf('Passband ripple = %.4f dB\n', ripple);

% Phase Response
subplot(3,2,4);
phase = unwrap(angle(h_z));
plot(w,phase, 'LineWidth', 1.2);
title('Figure 4: Phase Response');
xlabel('Frequency (rad/sample)');
ylabel('Phase (radians)');
grid on;

% Group Delay
gd = grpdelay(b,a,w);
subplot(3,2,5);
plot(w,gd, 'LineWidth', 1.2);
title('Figure 5: Group Delay');
xlabel('Frequency (rad/sample)');
ylabel('Group Delay (samples)');
grid on;

% Impulse Response
h_n = impz(b,a,10);
subplot(3,2,6);
N = 0:9;
stem(N,h_n, 'filled');
title('Figure 6: Impulse Response');
xlabel('n (samples)');
ylabel('Amplitude');
grid on;
