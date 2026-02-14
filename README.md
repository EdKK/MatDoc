# MatDoc - Análise de Dados Cinéticos

[![License: CC0-1.0](https://img.shields.io/badge/License-CC0_1.0-lightgrey.svg)](http://creativecommons.org/publicdomain/zero/1.0/)
[![MATLAB](https://img.shields.io/badge/MATLAB-R2020a+-blue.svg)](https://www.mathworks.com/products/matlab.html)

## Descrição

MatDoc é um conjunto de scripts MATLAB desenvolvidos para análise de dados cinéticos como parte de um projeto de doutorado na Universidade Federal de Minas Gerais (UFMG). O projeto inclui implementações de métodos de análise CAE (Computer-Aided Engineering) e análise convencional para processamento e visualização de dados experimentais.

## Estrutura do Repositório

```
MatDoc/
├── scripts/              # Scripts principais de análise
│   ├── AnaliseBoteCAE2022BasicoP.mlx    # Análise CAE
│   ├── AnaliseBoteCon2022BasicoP.mlx    # Análise convencional
│   └── utils/                           # Funções auxiliares
├── data/                 # Dados experimentais
│   ├── raw/                # Dados brutos
│   ├── processed/          # Dados processados
│   └── README.md           # Documentação dos dados
├── results/              # Resultados das análises
│   ├── figures/            # Gráficos e visualizações
│   ├── tables/             # Tabelas de resultados
│   └── reports/            # Relatórios gerados
├── docs/                 # Documentação técnica
│   ├── methodology.md      # Descrição metodológica
│   └── tutorials/          # Tutoriais de uso
│       └── getting_started.md
├── examples/             # Exemplos de uso
│   └── example_01_basic.mlx
├── tests/                # Testes (futuro)
├── CITATION.cff          # Informações de citação
├── CHANGELOG.md          # Histórico de mudanças
└── README.md             # Este arquivo
```

## Requisitos

### Software
- **MATLAB R2020a ou superior**
- Toolboxes recomendadas:
  - Statistics and Machine Learning Toolbox
  - Signal Processing Toolbox
  - Curve Fitting Toolbox

### Sistema Operacional
- Windows 10/11
- macOS 10.14+
- Linux (Ubuntu 18.04+)

## Instalação

1. Clone o repositório:
```bash
git clone https://github.com/EdKK/MatDoc.git
cd MatDoc
```

2. Abra o MATLAB e navegue até o diretório do projeto:
```matlab
cd('caminho/para/MatDoc')
```

3. Adicione as pastas necessárias ao path do MATLAB:
```matlab
addpath('scripts');
addpath('scripts/utils');
```

## Uso

### Scripts Principais

#### AnaliseBoteCAE2022BasicoP.mlx
Script de análise utilizando métodos CAE (Computer-Aided Engineering). Este script implementa:
- Pré-processamento de dados cinéticos
- Análise automatizada com técnicas de engenharia assistida por computador
- Visualização avançada de resultados
- Exportação de dados processados

**Como usar:**
1. Abra o arquivo `scripts/AnaliseBoteCAE2022BasicoP.mlx` no MATLAB
2. Configure os parâmetros de entrada na seção inicial
3. Execute todas as seções sequencialmente
4. Os resultados serão salvos em `results/`

#### AnaliseBoteCon2022BasicoP.mlx
Script de análise utilizando métodos convencionais. Este script implementa:
- Análise convencional de dados cinéticos
- Processamento manual e estatístico
- Comparação com métodos CAE
- Geração de relatórios

**Como usar:**
1. Abra o arquivo `scripts/AnaliseBoteCon2022BasicoP.mlx` no MATLAB
2. Configure os parâmetros de entrada na seção inicial
3. Execute todas as seções sequencialmente
4. Os resultados serão salvos em `results/`

### Exemplo Básico

Para um exemplo introdutório, consulte `examples/example_01_basic.mlx`:

```matlab
% Navegue até o diretório examples
cd examples

% Abra e execute o exemplo básico
open example_01_basic.mlx
```

Para mais detalhes, consulte a [documentação completa](docs/tutorials/getting_started.md).

## Resultados

Os scripts geram diversos tipos de resultados:

- **Figuras**: Gráficos e visualizações em `results/figures/`
- **Tabelas**: Dados tabulares em formatos MATLAB (.mat) e texto
- **Relatórios**: Documentos consolidados com análises completas

## Contexto Acadêmico

Este trabalho foi desenvolvido como parte de um projeto de doutorado em:

- **Instituição**: Universidade Federal de Minas Gerais (UFMG)
- **Programa**: Programa de Pós-Graduação em Engenharia Mecânica
- **Área**: Análise de Dados Cinéticos
- **Período**: 2022-2023

## Documentação

- [Metodologia Detalhada](docs/methodology.md) - Descrição completa dos métodos utilizados
- [Tutorial Inicial](docs/tutorials/getting_started.md) - Guia passo a passo para começar
- [Estrutura dos Dados](data/README.md) - Informações sobre os dados utilizados

## Citação

Se você utilizar este código em sua pesquisa, por favor cite:

```bibtex
@software{Campos_MatDoc_2023,
  author = {Campos, Edgardo},
  title = {MatDoc - Análise de Dados Cinéticos},
  year = {2023},
  url = {https://github.com/EdKK/MatDoc},
  license = {CC0-1.0}
}
```

Ou utilize o arquivo [CITATION.cff](CITATION.cff) para citação automatizada.

## Contribuindo

Contribuições são bem-vindas! Para contribuir:

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## Licença

Este projeto está sob a licença CC0-1.0. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## Contato

Edgardo Campos - [@EdKK](https://github.com/EdKK)

Link do Projeto: [https://github.com/EdKK/MatDoc](https://github.com/EdKK/MatDoc)

## Agradecimentos

- Universidade Federal de Minas Gerais (UFMG)
- Programa de Pós-Graduação em Engenharia Mecânica
- Laboratório de Análise Cinética
- Orientadores e colegas que contribuíram para este trabalho
- Comunidade MATLAB pela documentação e suporte

## Histórico de Versões

Para ver o histórico completo de mudanças, consulte o [CHANGELOG.md](CHANGELOG.md).

---

**Nota**: Este é um projeto acadêmico em desenvolvimento. Para questões ou sugestões, por favor abra uma [issue](https://github.com/EdKK/MatDoc/issues).
