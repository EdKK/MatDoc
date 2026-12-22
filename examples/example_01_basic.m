%% Exemplo Básico de Uso - MatDoc
% Este exemplo demonstra como executar uma análise básica de dados cinéticos
% usando os métodos implementados no MatDoc.
%
% Autor: Edgardo Campos
% Data: 2023-08-03
% Projeto: MatDoc - Análise de Dados Cinéticos

%% Configuração Inicial
% Limpa o workspace e fecha figuras abertas
clear; clc; close all;

% Adiciona pastas necessárias ao path
addpath('../scripts');
addpath('../scripts/utils');

% Define parâmetros de estilo para gráficos
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');
set(groot, 'defaultTextInterpreter', 'latex');

fprintf('=== MatDoc - Exemplo Básico ===\n\n');

%% Carregar Dados
% Para este exemplo, vamos criar dados sintéticos que simulam
% dados cinéticos reais com ruído

fprintf('Carregando dados...\n');

% Vetor de tempo (0 a 10 segundos, 100 Hz)
t = 0:0.01:10;

% Simula dados cinéticos (seno com ruído)
% Representa uma oscilação típica em análise de movimento
y = sin(2*pi*0.5*t) + 0.1*randn(size(t));

% Adiciona alguns outliers para simular artefatos
idx_outliers = [150, 300, 550, 750];
y(idx_outliers) = y(idx_outliers) + 2*randn(size(idx_outliers));

fprintf('Dados carregados: %d amostras\n', length(t));
fprintf('Taxa de amostragem: %.0f Hz\n', 1/mean(diff(t)));
fprintf('Duração: %.1f segundos\n\n', t(end));

%% Pré-processamento
% Aplica filtragem para remover ruído

fprintf('Aplicando pré-processamento...\n');

% Filtragem usando média móvel (smoothdata)
janela = 5;
y_filtered = smoothdata(y, 'movmean', janela);

fprintf('Filtro aplicado: Média móvel (janela = %d)\n\n', janela);

%% Visualização dos Dados
% Gera gráfico comparando dados originais e filtrados

fprintf('Gerando visualizações...\n');

figure('Position', [100, 100, 800, 600]);

% Subplot 1: Dados completos
subplot(2, 1, 1);
plot(t, y, 'b.', 'MarkerSize', 4, 'DisplayName', 'Dados originais');
hold on;
plot(t, y_filtered, 'r-', 'LineWidth', 2, 'DisplayName', 'Dados filtrados');
plot(t(idx_outliers), y(idx_outliers), 'ko', 'MarkerSize', 8, ...
     'MarkerFaceColor', 'y', 'DisplayName', 'Outliers');
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Análise Cinética - Visão Completa');
legend('show', 'Location', 'northeast');
grid on;
hold off;

% Subplot 2: Zoom em uma região específica
subplot(2, 1, 2);
idx_zoom = t >= 4 & t <= 6;
plot(t(idx_zoom), y(idx_zoom), 'b.', 'MarkerSize', 6, 'DisplayName', 'Dados originais');
hold on;
plot(t(idx_zoom), y_filtered(idx_zoom), 'r-', 'LineWidth', 2, 'DisplayName', 'Dados filtrados');
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Análise Cinética - Detalhe (4-6s)');
legend('show', 'Location', 'northeast');
grid on;
hold off;

fprintf('Gráficos gerados com sucesso!\n\n');

%% Análise Estatística
% Calcula estatísticas descritivas dos dados

fprintf('=== Análise Estatística ===\n\n');

% Estatísticas dos dados originais
media_original = mean(y);
desvio_original = std(y);
minimo_original = min(y);
maximo_original = max(y);

% Estatísticas dos dados filtrados
media_filtrada = mean(y_filtered);
desvio_filtrado = std(y_filtered);
minimo_filtrado = min(y_filtered);
maximo_filtrado = max(y_filtered);

% Exibe resultados
fprintf('Dados Originais:\n');
fprintf('  Média:         %.4f\n', media_original);
fprintf('  Desvio padrão: %.4f\n', desvio_original);
fprintf('  Mínimo:        %.4f\n', minimo_original);
fprintf('  Máximo:        %.4f\n', maximo_original);
fprintf('\n');

fprintf('Dados Filtrados:\n');
fprintf('  Média:         %.4f\n', media_filtrada);
fprintf('  Desvio padrão: %.4f\n', desvio_filtrado);
fprintf('  Mínimo:        %.4f\n', minimo_filtrado);
fprintf('  Máximo:        %.4f\n', maximo_filtrado);
fprintf('\n');

% Calcula redução de ruído
reducao_ruido = (1 - desvio_filtrado/desvio_original) * 100;
fprintf('Redução de ruído: %.1f%%\n\n', reducao_ruido);

%% Análise de Qualidade
% Avalia a qualidade dos dados

fprintf('=== Análise de Qualidade ===\n\n');

% Detecção de outliers usando z-score
z_scores = abs((y - media_original) / desvio_original);
outliers_detectados = sum(z_scores > 3);

fprintf('Outliers detectados (z-score > 3): %d\n', outliers_detectados);
fprintf('Percentual de outliers: %.2f%%\n', (outliers_detectados/length(y))*100);

% Calcula SNR (Signal-to-Noise Ratio)
sinal = y_filtered;
ruido = y - y_filtered;
snr = 10 * log10(var(sinal) / var(ruido));

fprintf('Razão Sinal-Ruído (SNR): %.2f dB\n\n', snr);

%% Análise Espectral Simples
% Análise básica no domínio da frequência

fprintf('=== Análise Espectral ===\n\n');

% FFT dos dados filtrados
N = length(y_filtered);
Y = fft(y_filtered);
P2 = abs(Y/N);
nPos = floor(N/2);
P1 = P2(1:nPos+1);
if mod(N, 2) == 0
    % Para N par, a componente de Nyquist não deve ser duplicada.
    P1(2:end-1) = 2*P1(2:end-1);
else
    % Para N ímpar, todas as frequências positivas têm par negativo.
    P1(2:end) = 2*P1(2:end);
end

% Vetor de frequências
Fs = 1/mean(diff(t));
f = Fs*(0:nPos)/N;

% Encontra frequência dominante
[~, idx_max] = max(P1(2:end));  % Ignora DC component
freq_dominante = f(idx_max+1);

fprintf('Frequência dominante: %.2f Hz\n', freq_dominante);
fprintf('Período correspondente: %.2f s\n\n', 1/freq_dominante);

% Visualiza espectro
figure('Position', [150, 150, 800, 400]);
plot(f, P1, 'b-', 'LineWidth', 1.5);
xlabel('Frequência (Hz)');
ylabel('Amplitude');
title('Espectro de Frequências');
grid on;
xlim([0, 5]);  % Mostra até 5 Hz

%% Exportar Resultados
% Salva resultados em arquivos

fprintf('=== Exportando Resultados ===\n\n');

% Cria diretórios se não existirem
if ~exist('../results/figures', 'dir')
    mkdir('../results/figures');
    fprintf('Diretório criado: ../results/figures/\n');
end

if ~exist('../results', 'dir')
    mkdir('../results');
    fprintf('Diretório criado: ../results/\n');
end

% Salva figuras
try
    saveas(1, '../results/figures/exemplo_basico_analise.png');
    fprintf('Figura salva: exemplo_basico_analise.png\n');
    
    saveas(2, '../results/figures/exemplo_basico_espectro.png');
    fprintf('Figura salva: exemplo_basico_espectro.png\n');
catch ME
    fprintf('Aviso: Não foi possível salvar as figuras.\n');
    fprintf('Erro: %s\n', ME.message);
end

% Salva dados processados
resultado = struct();
resultado.tempo = t;
resultado.dados_originais = y;
resultado.dados_filtrados = y_filtered;
resultado.estatisticas_originais = struct('media', media_original, ...
                                          'desvio', desvio_original, ...
                                          'minimo', minimo_original, ...
                                          'maximo', maximo_original);
resultado.estatisticas_filtradas = struct('media', media_filtrada, ...
                                          'desvio', desvio_filtrado, ...
                                          'minimo', minimo_filtrado, ...
                                          'maximo', maximo_filtrado);
resultado.qualidade = struct('outliers', outliers_detectados, ...
                            'snr', snr, ...
                            'freq_dominante', freq_dominante);
resultado.parametros = struct('janela_filtro', janela, ...
                             'taxa_amostragem', Fs);
resultado.timestamp = datetime('now');

try
    save('../results/exemplo_basico_resultado.mat', 'resultado');
    fprintf('Dados salvos: exemplo_basico_resultado.mat\n');
catch ME
    fprintf('Aviso: Não foi possível salvar os dados.\n');
    fprintf('Erro: %s\n', ME.message);
end

%% Conclusão
fprintf('\n=== Análise Concluída com Sucesso! ===\n\n');
fprintf('Próximos passos:\n');
fprintf('1. Explore os resultados em ../results/\n');
fprintf('2. Consulte a documentação em ../docs/\n');
fprintf('3. Experimente com seus próprios dados\n');
fprintf('4. Consulte os scripts principais em ../scripts/\n\n');

fprintf('Para mais informações, visite:\n');
fprintf('https://github.com/EdKK/MatDoc\n\n');
