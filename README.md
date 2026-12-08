# Pipeline de Dados: Brasileirão (Grupo 10)

Disciplina de Data Science, Turma B, UniEVANGÉLICA. Prof. Willian.

## Tema e pergunta-guia

Campeonato Brasileiro Série A (2003-2024).
Pergunta-guia: o mandante ainda tem vantagem? Posse de bola e finalizações ganham jogo?

## Integrantes

- Eduarda Fernandes Pires - 2310912
- Erick Nepomuceno Ribeiro Silva - 2310817
- Gabriel Francisco Vaz Azevedo - 2313079
- Kalleb Claudino de Souza - 2312735
- Karllos Eduardo Gomes Silva - 2320573
- Igor Samuel Candido de Souza - 2310951

## Fontes
| Fonte | Publicador | Link | Coleta | Formato |
|---|---|---|---|---|
| Partidas (principal) | adaoduque (GitHub) | https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-full.csv | 03/12/2026 | CSV |
| Estatísticas por clube e partida | adaoduque (GitHub) | https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-estatisticas-full.csv | 03/12/2026 | CSV |
| Gols | adaoduque (GitHub) | https://github.com/adaoduque/Brasileirao_Dataset/blob/master/campeonato-brasileiro-gols.csv | 03/12/2026 | CSV |
| Estádios do Brasil (Wikipédia) | Wikipédia | https://pt.wikipedia.org/wiki/Lista_de_est%C3%A1dios_de_futebol_do_Brasil | 03/12/2026 | HTML (read_html) |

## Como rodar

1. Baixe ou clone este repositório.
2. Instale as bibliotecas necessárias:
   ```bash
   pip install -r requirements.txt
   ```
3. Abra os notebooks na pasta `notebooks/` utilizando o Jupyter Notebook ou Google Colab.
4. Execute os notebooks na seguinte ordem:
   - `01_extracao_integracao.ipynb`: realiza a extração, limpeza e integração dos dados, gerando os arquivos tratados.
   - `02_etl_sql.ipynb`: carrega os dados tratados no banco SQLite (`dados/projeto.db`) e executa as consultas SQL.
5. Execute todas as células de cada notebook, do início ao fim, respeitando a ordem de execução.
