# Guia de Início Rápido - MatDoc

## Bem-vindo ao MatDoc!

Este tutorial guiará você pelos primeiros passos para utilizar o MatDoc em suas análises de dados cinéticos.

## Pré-requisitos

Antes de começar, certifique-se de que você tem:

- ✅ MATLAB R2020a ou superior instalado
- ✅ As toolboxes recomendadas (Statistics, Signal Processing, Curve Fitting)
- ✅ O repositório MatDoc clonado em seu computador

## Passo 1: Configuração Inicial

### 1.1 Abra o MATLAB

Inicie o MATLAB e navegue até o diretório onde você clonou o MatDoc:

```matlab
cd('C:/caminho/para/MatDoc')  % Windows
% ou
cd('/caminho/para/MatDoc')     % macOS/Linux
```

### 1.2 Adicione as Pastas ao Path

Execute os seguintes comandos para adicionar as pastas necessárias ao path do MATLAB:

```matlab
addpath('scripts');
addpath('scripts/utils');
addpath('examples');
```

**Dica**: Para tornar estas configurações permanentes, use `savepath` após os comandos acima.

### 1.3 Verifique a Instalação

Teste se tudo está configurado corretamente:

```matlab
% Verifique se as pastas estão no path
path

% Teste se você consegue acessar os scripts
which AnaliseBoteCAE2022BasicoP.mlx
```

## Passo 2: Seu Primeiro Exemplo

### 2.1 Execute o Exemplo Básico

O exemplo básico demonstra os conceitos fundamentais do MatDoc:

```matlab
% Navegue até a pasta examples
cd examples

% Abra o exemplo no MATLAB
open example_01_basic.mlx
```

### 2.2 Entenda o Fluxo do Exemplo

O exemplo básico segue este fluxo:

1. **Configuração Inicial**: Limpa o workspace e adiciona paths
2. **Carregamento de Dados**: Cria ou carrega dados de exemplo
3. **Processamento**: Aplica filtragem e normalização
4. **Visualização**: Gera gráficos dos resultados
5. **Análise Estatística**: Calcula métricas descritivas
6. **Exportação**: Salva resultados

### 2.3 Execute o Exemplo Passo a Passo

No MATLAB Live Editor:
1. Clique em "Run Section" para cada seção
2. Observe os resultados após cada seção
3. Examine os gráficos gerados
4. Verifique os resultados estatísticos

## Passo 3: Trabalhando com Seus Dados

### 3.1 Preparação dos Dados

Organize seus dados na estrutura esperada:

```
data/
├── raw/              # Coloque seus dados brutos aqui
└── processed/        # Dados processados serão salvos aqui
```

### 3.2 Formato dos Dados

Os dados devem estar em formato que o MATLAB possa ler:
- Arquivos .mat (recomendado)
- Arquivos .csv ou .txt
- Arrays do MATLAB

Exemplo de estrutura de dados:

```matlab
% Dados cinéticos típicos
dados.tempo = [0:0.01:10]';      % Vetor de tempo
dados.posicao = [...];           % Dados de posição
dados.velocidade = [...];        % Dados de velocidade
dados.aceleracao = [...];        % Dados de aceleração
```

### 3.3 Carregue Seus Dados

```matlab
% Carregar arquivo .mat
load('data/raw/meus_dados.mat');

% Ou carregar arquivo CSV
dados = readmatrix('data/raw/meus_dados.csv');
```

## Passo 4: Análise CAE

### 4.1 Abra o Script de Análise CAE

```matlab
cd scripts
open AnaliseBoteCAE2022BasicoP.mlx
```

### 4.2 Configure os Parâmetros

Na primeira seção do script, ajuste os parâmetros conforme necessário:

```matlab
% Parâmetros de exemplo (ajuste conforme seu caso)
params.taxa_amostragem = 100;     % Hz
params.freq_corte = 10;            % Hz para filtro
params.janela_analise = [1, 100];  % Amostras
```

### 4.3 Execute a Análise

Execute todas as seções sequencialmente e observe:
- Mensagens de progresso no Command Window
- Gráficos gerados na janela de figuras
- Resultados salvos na pasta `results/`

## Passo 5: Análise Convencional

### 5.1 Abra o Script de Análise Convencional

```matlab
open AnaliseBoteCon2022BasicoP.mlx
```

### 5.2 Compare os Métodos

Execute este script com os mesmos dados e compare:
- Tempo de processamento
- Resultados obtidos
- Tipos de análises disponíveis

## Passo 6: Interpretação dos Resultados

### 6.1 Visualize os Gráficos

Os resultados são salvos em:

```
results/
├── figures/      # Gráficos em formato .png ou .fig
├── tables/       # Tabelas de dados
└── reports/      # Relatórios (se gerados)
```

### 6.2 Análise dos Dados Processados

```matlab
% Carregar resultados salvos
load('results/resultado_analise.mat');

% Visualizar estatísticas
summary(resultado)

% Gerar gráfico adicional
figure;
plot(resultado.tempo, resultado.dados_processados);
title('Dados Processados');
xlabel('Tempo (s)');
ylabel('Amplitude');
grid on;
```

## Passo 7: Próximos Passos

### 7.1 Explore a Documentação

- Leia a [metodologia detalhada](../methodology.md)
- Consulte o [README principal](../../README.md)
- Revise a [documentação dos dados](../../data/README.md)

### 7.2 Personalize Suas Análises

Alguns pontos de personalização comuns:

1. **Parâmetros de Filtragem**:
```matlab
% Ajuste a frequência de corte
params.freq_corte = 15;  % Hz
```

2. **Visualização**:
```matlab
% Personalize cores e estilos
plot(t, y, 'Color', [0.2 0.4 0.8], 'LineWidth', 2);
```

3. **Exportação**:
```matlab
% Salve em formato diferente
saveas(gcf, 'results/figures/meu_grafico.pdf');
```

### 7.3 Automação

Para processar múltiplos arquivos:

```matlab
% Lista de arquivos
arquivos = dir('data/raw/*.mat');

% Loop de processamento
for i = 1:length(arquivos)
    fprintf('Processando arquivo %d de %d...\n', i, length(arquivos));
    
    % Carregue e processe cada arquivo
    dados = load(fullfile(arquivos(i).folder, arquivos(i).name));
    
    % Sua análise aqui
    % ...
    
    % Salve resultados
    save(sprintf('results/resultado_%02d.mat', i), 'resultado');
end
```

## Dicas e Boas Práticas

### Organização
- ✅ Mantenha dados brutos separados dos processados
- ✅ Use nomes de arquivo descritivos
- ✅ Documente seus parâmetros

### Performance
- ⚡ Pré-aloque arrays quando possível
- ⚡ Use vetorização ao invés de loops quando possível
- ⚡ Salve resultados intermediários em análises longas

### Depuração
- 🐛 Use `disp()` ou `fprintf()` para debug
- 🐛 Visualize dados intermediários
- 🐛 Teste com subconjuntos pequenos primeiro

### Backup
- 💾 Faça backup regular dos resultados
- 💾 Use controle de versão para código
- 💾 Documente modificações importantes

## Resolução de Problemas Comuns

### Erro: "Undefined function or variable"
**Solução**: Verifique se as pastas estão no path:
```matlab
addpath('scripts');
addpath('scripts/utils');
```

### Erro: "Out of Memory"
**Solução**: 
- Processe dados em lotes menores
- Aumente a memória virtual do sistema
- Use `clear` para liberar variáveis não utilizadas

### Resultados Inesperados
**Solução**:
- Verifique a qualidade dos dados de entrada
- Confirme os parâmetros de análise
- Compare com resultados conhecidos

### Gráficos não Aparecem
**Solução**:
```matlab
% Force a criação de nova figura
figure;

% Ou atualize a figura existente
drawnow;
```

## Suporte

Se você encontrar problemas:

1. Consulte a [documentação completa](../../README.md)
2. Verifique [issues existentes](https://github.com/EdKK/MatDoc/issues)
3. Abra uma nova issue com:
   - Descrição do problema
   - Código para reproduzir
   - Mensagens de erro
   - Versão do MATLAB

## Recursos Adicionais

- 📚 [Documentação do MATLAB](https://www.mathworks.com/help/matlab/)
- 📚 [MATLAB Central](https://www.mathworks.com/matlabcentral/)
- 📚 [Metodologia Detalhada](../methodology.md)

---

**Parabéns!** Você completou o tutorial de início rápido. Agora você está pronto para usar o MatDoc em suas análises!

Para questões ou sugestões sobre este tutorial, abra uma [issue no GitHub](https://github.com/EdKK/MatDoc/issues).
