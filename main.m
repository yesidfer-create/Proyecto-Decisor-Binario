
clear; clc; close all;

% 1. Parámetros
snr_db = 0:2:12;          % Rango de SNR (bajamos el máximo a 12 para no esperar tanto)
N_bits = 1000000;         % 1 millón de bits para que sea más precisa la simulación
canales = {'gaussiano', 'uniforme', 'laplaciano'};
colores = {'b', 'r', 'g'}; % Azul, Rojo, Verde

% Preparar figura para BER
figure(1); hold on; grid on;

for c = 1:length(canales)
    canal_actual = canales{c};
    ber_sim = zeros(1, length(snr_db));
    ber_teo = zeros(1, length(snr_db));

    fprintf('Simulando canal %s...\n', canal_actual);

    % Bucle de SNR
    for i = 1:length(snr_db)
        % Simulación
        [ber_sim(i), ~] = simular_canal(snr_db(i), N_bits, canal_actual);

        % Teórica
        ber_teo(i) = ber_teorica(snr_db(i), canal_actual);
    end

    % Graficar Simulación (puntos) y Teoría (línea)
    % Usamos max() para evitar que el logaritmo falle si ber_sim es 0
    ber_sim_plot = max(ber_sim, 1e-6); 

    semilogy(snr_db, ber_sim_plot, ['o' colores{c}], 'MarkerFaceColor', colores{c});
    semilogy(snr_db, ber_teo, ['-' colores{c}], 'LineWidth', 1.5);
end

% Detalles de la gráfica (RF3a)
title('Curva de Desempeño BER vs SNR');
xlabel('E_b/N_0 (dB)');
ylabel('Tasa de Error de Bit (BER)');
legend('Gauss Sim', 'Gauss Teo', 'Unif Sim', 'Unif Teo', 'Lap Sim', 'Lap Teo', 'Location', 'southwest');
ylim([1e-6 1]);
set(gca, 'YScale', 'log');