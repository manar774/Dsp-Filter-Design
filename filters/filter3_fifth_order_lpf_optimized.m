clc;
clear;

n = 1024;
w = linspace(-pi, pi, n);

% Define initial poles and zeros
p1 = 0.886*exp(1i*0.2*pi);
p2 = 0.886*exp(1i*0.1*pi);
z1 = exp(1i*0.3*pi);
z2 = exp(1i*0.65*pi);
poles = [0.6, p1, conj(p1), p2, conj(p2)];
zeros = [z1, conj(z1), z2, conj(z2)];

a = poly(poles);
b = poly(zeros);

% First Figure - Before Optimization
figure;
subplot(3,2,1);
zplane(b,a);
title('Figure 1: Pole-Zero Plot (Before Optimization)');
xlabel('Real Part'); ylabel('Imaginary Part'); grid on;

h_z = freqz(b,a,w);

% Normalize magnitude response
mag_h_z = 20*log10(abs(h_z) / max(abs(h_z)));
subplot(3,2,2);
plot(w,mag_h_z,'LineWidth',1.2);
title('Figure 2: Magnitude Response (Before Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

subplot(3,2,3);
plot(w,mag_h_z,'LineWidth',1.2);
title('Figure 3: Passband Magnitude (Before Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
xlim([-0.2*pi,0.2*pi]);
grid on;

idx_pass = abs(w) <= 0.32;
ripple = max(mag_h_z(idx_pass)) - min(mag_h_z(idx_pass));
disp(['Ripple before optimization: ', num2str(ripple), ' dB']);

subplot(3,2,4);
phase = unwrap(angle(h_z));
plot(w,phase,'LineWidth',1.2);
title('Figure 4: Phase Response (Before Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Phase (radians)');
grid on;

gd = grpdelay(b,a,w);
subplot(3,2,5);
plot(w,gd,'LineWidth',1.2);
title('Figure 5: Group Delay (Before Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Samples');
grid on;

h_n = impz(b,a,20);
subplot(3,2,6);
N = 0:19;
stem(N,h_n,'filled');
title('Figure 6: Impulse Response (Before Optimization)');
xlabel('n');
ylabel('h[n]');
grid on;

%% Optimization
a_vals = -0.99:0.01:0.99;
ripple_besta = inf;
best_a1 = 0.6; % initialize with 0.6

for besta = a_vals
    p1 = 0.886*exp(1i*0.2*pi);
    p2 = 0.886*exp(1i*0.1*pi);
    z1 = exp(1i*0.3*pi);
    z2 = exp(1i*0.65*pi);
    
    poles = [besta, p1, conj(p1), p2, conj(p2)];
    zeros = [z1, conj(z1), z2, conj(z2)];
    
    a = poly(poles);
    b = poly(zeros);
    
    h_z = freqz(b,a,w);
    mag_h_z = 20*log10(abs(h_z) / max(abs(h_z))); % Normalize inside loop
    
    idx_pass = abs(w) <= 0.31;
    rippleloop = max(mag_h_z(idx_pass)) - min(mag_h_z(idx_pass));
    
    if rippleloop < 0.5 && rippleloop < ripple_besta
        best_a1 = besta;
        ripple_besta = rippleloop;
    end
end

% After optimization
poles = [best_a1, p1, conj(p1), p2, conj(p2)];
zeros = [z1, conj(z1), z2, conj(z2)];
optimized_a = poly(poles);
optimized_b = poly(zeros);

% Second Figure - After Optimization
figure;
subplot(3,2,1);
zplane(optimized_b, optimized_a);
title('Figure 7: Pole-Zero Plot (After Optimization)');
xlabel('Real Part'); ylabel('Imaginary Part'); grid on;

h_z_optimized = freqz(optimized_b, optimized_a, w);

% Normalize optimized magnitude response
mag_h_z_optimized = 20*log10(abs(h_z_optimized) / max(abs(h_z_optimized)));
subplot(3,2,2);
plot(w,mag_h_z_optimized,'LineWidth',1.2);
title('Figure 8: Magnitude Response (After Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

subplot(3,2,3);
plot(w,mag_h_z_optimized,'LineWidth',1.2);
title('Figure 9: Passband Magnitude (After Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
xlim([-0.2*pi,0.2*pi]);
grid on;

idx_pass = abs(w) <= 0.31;
ripple_optimized = max(mag_h_z_optimized(idx_pass)) - min(mag_h_z_optimized(idx_pass));
disp(['Ripple after optimization: ', num2str(ripple_optimized), ' dB']);

subplot(3,2,4);
phase_optimized = unwrap(angle(h_z_optimized));
plot(w,phase_optimized,'LineWidth',1.2);
title('Figure 10: Phase Response (After Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Phase (radians)');
grid on;

gd_optimized = grpdelay(optimized_b, optimized_a, w);
subplot(3,2,5);
plot(w,gd_optimized,'LineWidth',1.2);
title('Figure 11: Group Delay (After Optimization)');
xlabel('Frequency (rad/sample)');
ylabel('Samples');
grid on;

h_n_optimized = impz(optimized_b, optimized_a, 150);
subplot(3,2,6);
N = 0:149;
stem(N,h_n_optimized,'filled');
title('Figure 12: Impulse Response (After Optimization)');
xlabel('n');
ylabel('h[n]');
grid on;
