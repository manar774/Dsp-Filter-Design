clc;
clear;
poles_f1 = [0.6, -0.6];
n = 1024;
w = linspace(-pi, pi, n);

for i = 1:length(poles_f1)
    a = [1, poles_f1(i)];
    b = 1;
    
    figure(i);

    % Pole-Zero Plot
    subplot(3,2,1);
    zplane(b, a);
    title(['Figure 1: Pole-Zero Plot (Pole = ', num2str(poles_f1(i)), ')']);
    xlabel('Real Axis');
    ylabel('Imaginary Axis');
    grid on;

    % Frequency Response (Magnitude) - Normalized
    h_z = freqz(b, a, w);
    mag_h_z = 20 * log10(abs(h_z) / max(abs(h_z))); % NORMALIZED here
    subplot(3,2,2);
    plot(w, mag_h_z, 'LineWidth', 1.2);
    title('Figure 2: Magnitude Response (dB)');
    xlabel('\omega (rad/sample)');
    ylabel('Magnitude (dB)');
    grid on;

    % Passband Magnitude Response Zoom
    if(i==2)
    subplot(3,2,3);
    plot(w,mag_h_z, 'LineWidth', 1.2);
    xlim([-0.4,0.4]);
    title('Figure 3: Passband Magnitude Response');
    xlabel('Frequency (rad/sample)');
    ylabel('Magnitude (dB)');
    grid on;
    else
    subplot(3,2,3);
    plot(w,mag_h_z, 'LineWidth', 1.2);
    xlim([2.7, pi]);
    title('Figure 3: Zoomed Magnitude Response');
    xlabel('\omega (rad/sample)');
    ylabel('Magnitude (dB)');
    grid on;
    end
    % Frequency Response (Phase)
    phase_h_z = unwrap(angle(h_z));
    subplot(3,2,4);
    plot(w, phase_h_z, 'LineWidth', 1.2);
    title('Figure 4: Phase Response');
    xlabel('\omega (rad/sample)');
    ylabel('Phase (radians)');
    grid on;

    % Group Delay
    gd = grpdelay(b, a, w);
    subplot(3,2,5);
    plot(w, gd, 'LineWidth', 1.2);
    title('Figure 5: Group Delay');
    xlabel('\omega (rad/sample)');
    ylabel('Delay (samples)');
    grid on;

    % Impulse Response
    h_n = impz(b, a, 10);
    subplot(3,2,6);
    N = 0:9;
    stem(N, h_n, 'filled');
    title('Figure 6: Impulse Response');
    xlabel('n');
    ylabel('h[n]');
    grid on;
end
