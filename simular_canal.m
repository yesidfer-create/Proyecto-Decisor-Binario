function [ber_sim, Y] = simular_canal(snr_db, N_bits, canal)
% 1. Convertir SNR de dB a lineal (Eb/N0)
Eb_N0 = 10^(snr_db / 10);

% 2. Definir parámetros del sistema
lambda = 1;               % Amplitud de los símbolos (+1 y -1)
Eb = lambda^2;            % Energía por bit
varianza = Eb / (2 * Eb_N0); % Varianza del ruido (N0/2 = Eb / 2(Eb/N0))
sigma = sqrt(varianza);   % Desviación estándar

% 3. Generar bits equiprobables (0 y 1) y mapear a símbolos (+lambda, -lambda)
bits = randi([0 1], 1, N_bits);
X = zeros(1, N_bits);
X(bits == 1) = lambda;
X(bits == 0) = -lambda;

% 4. Generar el ruido según el canal seleccionado
switch lower(canal)
    case 'gaussiano'
        Z = sigma * randn(1, N_bits);

    case 'uniforme'
        b = sqrt(3 * varianza); % Semiancho para varianza uniforme
        Z = -b + 2*b * rand(1, N_bits);

    case 'laplaciano'
        beta = sigma / sqrt(2); % Parámetro de escala laplaciano
        % MATLAB no tiene randlaplace nativo, así que usamos esta técnica:
        u = rand(1, N_bits) - 0.5;
        Z = -beta * sign(u) .* log(1 - 2*abs(u));

    otherwise
        error('Canal no reconocido');
end

% 5. Sumar ruido a la señal (Muestra antes del decisor)
Y = X + Z;

% 6. Aplicar el decisor (Umbral en 0)
bits_estimados = Y > 0;

% 7. Calcular la BER (Tasa de error de bit)
errores = sum(bits_estimados ~= bits);
ber_sim = errores / N_bits;
end