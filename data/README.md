# Estrutura de Dados - MatDoc

## Visão Geral

Este documento descreve a estrutura e organização dos dados utilizados no projeto MatDoc. Os dados são organizados em duas categorias principais: dados brutos (raw) e dados processados (processed).

## Estrutura de Diretórios

```
data/
├── raw/                # Dados brutos originais
├── processed/          # Dados após processamento
└── README.md          # Este arquivo
```

## Dados Brutos (raw/)

### Descrição
A pasta `raw/` contém dados experimentais brutos, não processados, coletados diretamente dos equipamentos de medição. Estes dados **não devem ser modificados** para preservar a integridade dos dados originais.

### Formato dos Arquivos

Os dados brutos podem estar em diversos formatos:

#### 1. Arquivos MATLAB (.mat)
Estrutura típica:
```matlab
dados_brutos.mat:
  - tempo: vetor [n×1] com marcas temporais (em segundos)
  - posicao: matriz [n×3] com coordenadas x, y, z
  - velocidade: matriz [n×3] com componentes de velocidade
  - aceleracao: matriz [n×3] com componentes de aceleração
  - metadados: struct com informações da coleta
    - data: data da coleta
    - sujeito: identificador do sujeito
    - condicao: condição experimental
    - equipamento: modelo do equipamento utilizado
```

#### 2. Arquivos CSV (.csv)
Formato tabular com colunas:
```
tempo, pos_x, pos_y, pos_z, vel_x, vel_y, vel_z, acel_x, acel_y, acel_z
0.000, 1.234, 2.345, 3.456, 0.123, 0.234, 0.345, 0.012, 0.023, 0.034
0.010, 1.235, 2.346, 3.457, 0.124, 0.235, 0.346, 0.013, 0.024, 0.035
...
```

#### 3. Arquivos de Texto (.txt)
Dados separados por espaço ou tabulação, com cabeçalho opcional.

### Convenções de Nomenclatura

Os arquivos brutos devem seguir o padrão:
```
[tipo]_[sujeito]_[condicao]_[data].extensao
```

Exemplos:
- `cinetica_S01_caminhada_20230601.mat`
- `movimento_S02_corrida_20230602.csv`
- `forca_S03_salto_20230603.txt`

### Metadados

Cada conjunto de dados deve incluir metadados com:
- **Data da coleta**: Quando os dados foram coletados
- **Identificador do sujeito**: Código anônimo do participante
- **Condição experimental**: Descrição da tarefa ou condição
- **Taxa de amostragem**: Frequência de coleta (Hz)
- **Equipamento**: Modelo e configuração do equipamento
- **Observações**: Notas relevantes sobre a coleta

## Dados Processados (processed/)

### Descrição
A pasta `processed/` contém dados que passaram por algum tipo de processamento, como filtragem, normalização, ou análise. Estes arquivos são gerados pelos scripts de análise.

### Formato dos Arquivos

#### Estrutura Típica (.mat)
```matlab
dados_processados.mat:
  - dados_brutos: referência aos dados originais
  - dados_filtrados: dados após filtragem
  - dados_normalizados: dados normalizados
  - estatisticas: struct com estatísticas descritivas
    - media: valor médio
    - desvio_padrao: desvio padrão
    - minimo: valor mínimo
    - maximo: valor máximo
  - parametros: parâmetros utilizados no processamento
    - filtro_tipo: tipo de filtro aplicado
    - filtro_ordem: ordem do filtro
    - freq_corte: frequência de corte (Hz)
  - timestamp: data/hora do processamento
```

### Convenções de Nomenclatura

Os arquivos processados devem seguir o padrão:
```
[tipo]_[sujeito]_[condicao]_[metodo]_processed.mat
```

Exemplos:
- `cinetica_S01_caminhada_CAE_processed.mat`
- `movimento_S02_corrida_convencional_processed.mat`
- `forca_S03_salto_filtrado_processed.mat`

## Variáveis e Unidades

### Variáveis Comuns

| Variável | Descrição | Unidade | Tipo |
|----------|-----------|---------|------|
| `tempo` | Vetor de tempo | segundos (s) | double [n×1] |
| `posicao` | Coordenadas espaciais | metros (m) | double [n×3] |
| `velocidade` | Componentes de velocidade | m/s | double [n×3] |
| `aceleracao` | Componentes de aceleração | m/s² | double [n×3] |
| `forca` | Componentes de força | Newton (N) | double [n×3] |
| `momento` | Componentes de momento | N·m | double [n×3] |
| `angulo` | Ângulos articulares | graus (°) ou radianos (rad) | double [n×k] |

### Sistema de Coordenadas

O projeto utiliza o sistema de coordenadas padrão:
- **Eixo X**: Direção ântero-posterior (frente-trás)
- **Eixo Y**: Direção médio-lateral (lado a lado)
- **Eixo Z**: Direção vertical (cima-baixo)

### Convenções de Sinais
- Valores positivos no eixo X: movimento para frente
- Valores positivos no eixo Y: movimento para a direita
- Valores positivos no eixo Z: movimento para cima

## Qualidade dos Dados

### Critérios de Aceitação

Dados devem atender aos seguintes critérios:

1. **Completude**: ≥ 95% dos dados presentes (máximo 5% de lacunas)
2. **Consistência**: Valores dentro de faixas fisiologicamente plausíveis
3. **Taxa de amostragem**: ≥ 100 Hz para dados cinéticos
4. **Ruído**: Razão sinal-ruído (SNR) > 10 dB

### Indicadores de Qualidade

Cada arquivo processado deve incluir indicadores de qualidade:

```matlab
qualidade.completude = 0.98;           % 98% dos dados presentes
qualidade.snr = 15.5;                  % SNR em dB
qualidade.outliers = 12;               % Número de outliers detectados
qualidade.status = 'aprovado';         % Status: 'aprovado', 'revisar', 'rejeitado'
```

## Adicionar Novos Dados

### Procedimento

1. **Preparação**:
   - Organize os dados no formato esperado
   - Prepare os metadados completos
   - Verifique a qualidade dos dados

2. **Nomenclatura**:
   - Use a convenção de nomes estabelecida
   - Inclua informações suficientes no nome do arquivo
   - Mantenha consistência com dados existentes

3. **Upload**:
   - Coloque arquivos brutos em `data/raw/`
   - Não modifique dados existentes
   - Documente a adição no changelog

4. **Validação**:
   ```matlab
   % Carregue os dados
   dados = load('data/raw/novo_arquivo.mat');
   
   % Verifique estrutura
   assert(isfield(dados, 'tempo'), 'Campo tempo não encontrado');
   assert(isfield(dados, 'posicao'), 'Campo posicao não encontrado');
   
   % Verifique dimensões
   n_amostras = length(dados.tempo);
   assert(size(dados.posicao, 1) == n_amostras, 'Dimensões inconsistentes');
   
   % Verifique valores
   assert(all(isfinite(dados.tempo)), 'Valores inválidos em tempo');
   ```

### Template para Novos Dados

Use este template ao criar novos arquivos de dados:

```matlab
% Template para dados cinéticos
dados_template = struct();

% Dados temporais
dados_template.tempo = [];              % [n×1] vetor de tempo em segundos

% Dados espaciais
dados_template.posicao = [];            % [n×3] coordenadas x, y, z em metros
dados_template.velocidade = [];         % [n×3] componentes em m/s
dados_template.aceleracao = [];         % [n×3] componentes em m/s²

% Metadados
dados_template.metadados = struct();
dados_template.metadados.data = datetime('now');
dados_template.metadados.sujeito = 'S01';
dados_template.metadados.condicao = 'teste';
dados_template.metadados.taxa_amostragem = 100;  % Hz
dados_template.metadados.equipamento = 'Sistema XYZ';
dados_template.metadados.observacoes = 'Notas relevantes';

% Informações de qualidade
dados_template.qualidade = struct();
dados_template.qualidade.completude = 1.0;
dados_template.qualidade.snr = inf;
dados_template.qualidade.outliers = 0;

% Salvar
save('data/raw/novo_arquivo.mat', '-struct', 'dados_template');
```

## Backup e Arquivamento

### Política de Backup

- **Frequência**: Backup semanal dos dados brutos
- **Localização**: Múltiplas localizações (local + nuvem)
- **Retenção**: Dados brutos mantidos indefinidamente
- **Versionamento**: Use controle de versão (Git) quando apropriado

### Procedimento de Backup

```bash
# Exemplo de script de backup
# Criar diretório de backup com timestamp
backup_dir="backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$backup_dir"

# Copiar dados brutos
cp -r data/raw/* "$backup_dir/"

# Comprimir
tar -czf "$backup_dir.tar.gz" "$backup_dir"

# Remover diretório temporário
rm -rf "$backup_dir"

echo "Backup criado: $backup_dir.tar.gz"
```

### Arquivamento de Longo Prazo

Para dados que não são mais ativamente utilizados:

1. Comprimir em formato `.tar.gz` ou `.zip`
2. Incluir README com descrição e metadados
3. Armazenar em repositório institucional ou nuvem
4. Manter cópia local e remota
5. Verificar integridade periodicamente

## Privacidade e Ética

### Anonimização

Todos os dados devem ser anonimizados:
- Use códigos (S01, S02, etc.) ao invés de nomes
- Remova informações identificáveis
- Mantenha chave de identificação separada e segura

### Consentimento

- Dados coletados com consentimento informado
- Conforme aprovação do comitê de ética
- Número do protocolo: [A ser preenchido]

### Compartilhamento

Antes de compartilhar dados:
- Verifique anonimização
- Confirme permissões de compartilhamento
- Considere sensibilidade dos dados
- Documente adequadamente

## Suporte

Para dúvidas sobre a estrutura de dados:

1. Consulte este documento
2. Verifique exemplos existentes
3. Entre em contato com o autor
4. Abra uma [issue no GitHub](https://github.com/EdKK/MatDoc/issues)

## Referências

- Diretrizes FAIR para dados científicos
- Boas práticas em gestão de dados de pesquisa
- Normas de privacidade e ética em pesquisa

---

**Última atualização**: 2023-08-03  
**Versão do documento**: 1.0
