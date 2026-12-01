function Pe = ber_teorica(snr_db, canal)
% Convierte la SNR de dB a lineal (Eb/N0)
Eb_N0 = 10.^(snr_db / 10);

% Evalúa el canal seleccionado
switch lower(canal)
    case 'gaussiano'
        % Fórmula: Q( sqrt(2*Eb/N0) )
        % Usamos erfc para no depender de toolboxes extra
        Pe = 0.5 * erfc(sqrt(Eb_N0)); 

    case 'uniforme'
        % Fórmula con la condición Eb/N0 < 1.5
        Pe = zeros(size(Eb_N0)); % Inicializamos en cero
        condicion = Eb_N0 < 1.5;
        Pe(condicion) = 0.5 * (1 - sqrt((2 * Eb_N0(condicion)) / 3));

    case 'laplaciano'
        % Fórmula: 0.5 * exp(-2*sqrt(Eb/N0))
        Pe = 0.5 * exp(-2 * sqrt(Eb_N0));

    otherwise
        error('Canal no reconocido. Usa: gaussiano, uniforme o laplaciano.');
end
end