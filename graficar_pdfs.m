% --- GRÁFICA DE PDFs ANTES DEL DECISOR (RF3b) ---
clear; clc; figure;

% 1. Parámetros para la prueba
snr_db = 8;                  % Usamos 8 dB para que las curvas se vean bien
Eb_N0 = 10^(snr_db/10);
lambda = 1;                  % Amplitud de la señal transmitida (+1)
varianza = lambda^2 / (2 * Eb_N0);
sigma = sqrt(varianza);

% Eje X (valores de la muestra Y)
y = linspace(-4, 6, 1000);

% 2. Calcular las tres PDFs (asumiendo que se transmitió +lambda)
% PDF Gaussiana
pdf_gauss = (1/(sqrt(2*pi*varianza))) * exp(-(y - lambda).^2 / (2*varianza));

% PDF Uniforme
b = sqrt(3 * varianza);
pdf_unif = (y >= lambda - b & y <= lambda + b) * (1/(2*b));

% PDF Laplaciana
beta = sigma / sqrt(2);
pdf_lap = (1/(2*beta)) * exp(-abs(y - lambda)/beta);

% 3. Graficar
plot(y, pdf_gauss, 'b', 'LineWidth', 2); hold on;
plot(y, pdf_unif, 'r', 'LineWidth', 2);
plot(y, pdf_lap, 'g', 'LineWidth', 2);

% 4. Línea del umbral de decisión (Y = 0)
xline(0, 'k--', 'LineWidth', 2);

% 5. Detalles visuales
title(sprintf('PDFs antes del decisor (Transmitiendo +\\lambda, SNR = %d dB)', snr_db));
xlabel('Muestra recibida Y');
ylabel('Densidad de Probabilidad f_Y(y)');
legend('Gaussiano', 'Uniforme', 'Laplaciano', 'Umbral de decisión (0)', 'Location', 'northwest');
grid on;