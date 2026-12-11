# Pipeline de Dados: Brasileirão (Grupo 10)

Projeto acadêmico desenvolvido na disciplina de **Data Science – Turma B**, da UniEVANGÉLICA, sob orientação do Prof. Willian.

O projeto utiliza dados históricos do Campeonato Brasileiro Série A, abrangendo o período de **2003 a 2024**, para investigar fatores associados aos resultados das partidas.

## Tema e pergunta-guia

**Tema:** Campeonato Brasileiro Série A (2003–2024).

**Pergunta central:**

> O mandante ainda tem vantagem? Posse de bola e finalizações ganham jogo?

O estudo busca identificar padrões nos resultados das partidas e avaliar a influência do mando de campo. Também investiga como a posse de bola e o número de finalizações, entre outros indicadores de desempenho, se relacionam com as vitórias, os empates e as derrotas dos clubes.

## Integrantes

- Eduarda Fernandes Pires – 2310912
- Erick Nepomuceno Ribeiro Silva – 2310817
- Gabriel Francisco Vaz Azevedo – 2313079
- Kalleb Claudino de Souza – 2312735
- Karllos Eduardo Gomes Silva – 2320573
- Igor Samuel Candido de Souza – 2310951

## Fontes de dados

| Fonte | Publicador | Formato |
|---|---|---|
| [Partidas do Brasileirão](https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-full.csv) | adaoduque – GitHub | CSV |
| [Estatísticas por clube e partida](https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-estatisticas-full.csv) | adaoduque – GitHub | CSV |
| [Gols das partidas](https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-gols.csv) | adaoduque – GitHub | CSV |
| [Lista de estádios de futebol do Brasil](https://pt.wikipedia.org/wiki/Lista_de_est%C3%A1dios_de_futebol_do_Brasil) | Wikipédia | HTML |

## Etapas do projeto

### CP1 – Extração, limpeza e integração

- Coleta das fontes de dados públicas.
- Inspeção e tratamento das bases.
- Padronização de informações e categorias.
- Integração dos dados de partidas, estatísticas, gols e estádios.
- Geração das bases tratadas para as etapas seguintes.

### CP2 – ETL e banco de dados SQL

- Estruturação do banco de dados SQLite.
- Modelagem das tabelas de fatos e dimensão.
- Criação e execução de consultas SQL analíticas.
- Desenvolvimento da VIEW `vw_analise_partidas`.
- Validação dos resultados das consultas SQL com análises em Python/Pandas.

### CP3 – Análise exploratória e visualização

- Definição das perguntas analíticas e hipóteses.
- Análise do desempenho dos mandantes e visitantes.
- Investigação da relação entre posse de bola, finalizações e resultados.
- Comparação dos dados antes e depois do tratamento.
- Construção de indicadores e visualizações exploratórias.
- Desenvolvimento de um dashboard consolidado para apresentação dos resultados.

## Visualizações

O projeto contempla diferentes tipos de visualização para explorar os dados e comunicar os principais padrões identificados.

| Arquivo | Análise |
|---|---|
| `00_antes_depois_arenas.png` | Comparação antes e depois da padronização das arenas |
| `01_resultado_mando.png` | Resultados conforme o mando de campo |
| `02_posse_por_resultado.png` | Posse de bola por resultado da partida |
| `03_chutes_no_alvo_por_resultado.png` | Finalizações no alvo por resultado |
| `04_media_gols_temporada.png` | Média de gols por temporada |
| `05_dispersao_posse_pontos.png` | Relação entre posse de bola e pontos |
| `06_boxplot_eficiencia.png` | Distribuição da eficiência das finalizações |
| `07_histograma_gols.png` | Distribuição da quantidade de gols |
| `08_mapa_calor_correlacoes.png` | Correlações entre variáveis numéricas |
| `09_dashboard_final.png` | Painel consolidado de indicadores e análises |

As imagens estão disponíveis na pasta [`figuras/`](figuras/).

## Estrutura do projeto

```text
Projeto-grupo10-futebol_Brasileiro/
│
├── dados/
│   ├── brutos/
│   ├── tratados/
│   └── projeto.db
│
├── docs/
│   └── Documentação do projeto
│
├── figuras/
│   ├── 00_antes_depois_arenas.png
│   ├── 01_resultado_mando.png
│   ├── 02_posse_por_resultado.png
│   ├── 03_chutes_no_alvo_por_resultado.png
│   ├── 04_media_gols_temporada.png
│   ├── 05_dispersao_posse_pontos.png
│   ├── 06_boxplot_eficiencia.png
│   ├── 07_histograma_gols.png
│   ├── 08_mapa_calor_correlacoes.png
│   └── 09_dashboard_final.png
│
├── notebooks/
│   ├── 01_extracao_integracao.ipynb
│   ├── 02_etl_sql.ipynb
│   └── 03_eda_visualizacao_FINAL.ipynb
│
├── sql/
│   └── consultas.sql
│
├── README.md
└── requirements.txt
```

## Como executar o projeto

### 1. Obter o repositório

Clone o repositório e entre na pasta do projeto:

```bash
git clone https://github.com/Kalleb12s/Projeto-grupo10-futebol_Brasileiro.git
cd Projeto-grupo10-futebol_Brasileiro
```

Ou faça o download dos arquivos diretamente pelo GitHub.

### 2. Instalar as dependências

No terminal, dentro da pasta do projeto, execute:

```bash
pip install -r requirements.txt
```

### 3. Executar os notebooks

Abra os arquivos utilizando Jupyter Notebook ou Google Colab e execute as etapas na seguinte ordem:

1. **`01_extracao_integracao.ipynb`** – extração, limpeza, tratamento e integração das bases de dados.
2. **`02_etl_sql.ipynb`** – estruturação do banco SQLite, criação das tabelas, execução das consultas SQL e validação dos resultados.
3. **`03_eda_visualizacao_FINAL.ipynb`** – análise exploratória, investigação das hipóteses, geração de indicadores e visualizações.

Execute todas as células de cada notebook, respeitando a sequência indicada.

Os arquivos processados e as visualizações geradas são armazenados nas pastas `dados/` e `figuras/`.

## Tecnologias e ferramentas

- **Python:** linguagem utilizada no processamento e análise dos dados.
- **Pandas:** manipulação, limpeza e integração das bases.
- **SQLite:** armazenamento estruturado e consultas relacionais.
- **SQL:** consultas e extração de indicadores analíticos.
- **Matplotlib e Seaborn:** geração de visualizações.
- **Jupyter Notebook / Google Colab:** ambiente de desenvolvimento e execução.
- **Git e GitHub:** versionamento e documentação do projeto.

## Pitch do projeto

Limpamos e integramos os dados do Brasileirão Série A para investigar como o mando de campo, a posse de bola e as finalizações se relacionam com os resultados das partidas. [Assista ao pitch do Grupo 10 no YouTube](https://youtu.be/KsZTmGIoEGg).

## Objetivo final

O projeto tem como objetivo transformar dados históricos do Campeonato Brasileiro em informações relevantes para a compreensão dos padrões de desempenho das equipes, investigando como fatores como mando de campo, posse de bola e número de finalizações se relacionam com os resultados das partidas.

Por meio de técnicas de tratamento, exploração e análise de dados, busca-se identificar tendências, estabelecer comparações e apresentar conclusões fundamentadas em evidências estatísticas, respeitando as limitações das bases utilizadas e distinguindo relações de correlação e causalidade.

---

**Disciplina:** Data Science – Turma B  
**Instituição:** UniEVANGÉLICA  
**Professor:** Willian  
**Grupo:** 10
