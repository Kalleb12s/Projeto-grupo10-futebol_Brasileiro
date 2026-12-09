# Dicionário de Dados — Brasileirão Série A (2003–2024)

**Projeto:** Pipeline de Dados — Grupo 10  
**Disciplina:** Data Science — Turma B | UniEVANGÉLICA  
**Professor:** Willian

## 1. Objetivo

Este documento descreve as tabelas, os campos e os relacionamentos utilizados no banco SQLite `dados/projeto.db`, desenvolvido para analisar partidas do Campeonato Brasileiro Série A no período de 2003 a 2024.

O banco contém duas tabelas de fatos (`fato_partida` e `fato_clube_partida`) e uma dimensão (`dim_estadio`).

## 2. Visão geral das tabelas

| Tabela | Granularidade | Chave primária |
|---|---|---|
| `fato_partida` | Uma linha por partida | `id` |
| `fato_clube_partida` | Uma linha por clube em cada partida | (`partida_id`, `clube`) |
| `dim_estadio` | Uma linha por chave padronizada de estádio | `chave_base` |

### Relacionamentos

- `fato_clube_partida.partida_id` referencia `fato_partida.id`. Cada partida pode possuir dois registros na tabela de clube-partida: um para o mandante e outro para o visitante.
- `fato_partida.chave_base` relaciona-se com `dim_estadio.chave_base`. O relacionamento permite complementar a partida com informações padronizadas do estádio.
- A estrutura lógica é dimensional: `fato_partida` e `fato_clube_partida` armazenam fatos em granularidades diferentes, enquanto `dim_estadio` armazena atributos do estádio.

## 3. Dicionário da tabela `fato_partida`

**Descrição:** reúne informações gerais de cada partida, placar, resultado e dados de estádio.  
**Chave primária:** `id`.

| Campo | Tipo SQLite | Descrição |
|---|---|---|
| `id` | INTEGER | Identificador único da partida. |
| `temporada` | INTEGER | Ano/temporada do campeonato associado à partida. |
| `data` | TEXT | Data em que a partida foi realizada. |
| `hora` | TEXT | Horário registrado para a partida. |
| `rodada` | INTEGER | Número da rodada do campeonato. |
| `mandante` | TEXT | Nome do clube mandante. |
| `visitante` | TEXT | Nome do clube visitante. |
| `mandante_estado` | TEXT | Estado associado ao clube mandante na base de origem. |
| `visitante_estado` | TEXT | Estado associado ao clube visitante na base de origem. |
| `arena` | TEXT | Nome da arena/estádio conforme a base de partidas. |
| `chave_base` | TEXT | Chave padronizada utilizada para relacionar a partida à dimensão de estádios. |
| `mandante_placar` | INTEGER | Quantidade de gols marcados pelo mandante. |
| `visitante_placar` | INTEGER | Quantidade de gols marcados pelo visitante. |
| `total_gols` | INTEGER | Soma dos gols marcados pelos dois clubes na partida. |
| `vencedor` | TEXT | Resultado identificado para a partida: clube vencedor ou indicação de empate, conforme padronização da base. |
| `gols_registrados` | INTEGER | Quantidade de registros de gols associados à partida na fonte de gols integrada. Pode ser nulo quando não há correspondência na fonte. |
| `estadio_wikipedia` | TEXT | Nome do estádio correspondente na fonte de estádios da Wikipédia, quando localizado. |
| `uf_estadio` | TEXT | Unidade federativa associada ao estádio na fonte complementar. |
| `capacidade_estadio` | INTEGER | Capacidade informada para o estádio na fonte complementar. |

## 4. Dicionário da tabela `fato_clube_partida`

**Descrição:** apresenta as informações sob a perspectiva de cada clube participante. Cada partida gera, em condições normais, dois registros: um para o mandante e outro para o visitante.  
**Chave primária composta:** (`partida_id`, `clube`).

| Campo | Tipo SQLite | Descrição |
|---|---|---|
| `partida_id` | INTEGER | Identificador da partida; relaciona-se com `fato_partida.id`. |
| `temporada` | INTEGER | Ano/temporada do campeonato. |
| `data` | TEXT | Data da partida. |
| `rodada` | INTEGER | Número da rodada. |
| `clube` | TEXT | Clube ao qual o registro se refere. |
| `adversario` | TEXT | Clube adversário na partida. |
| `mando` | TEXT | Indica se o clube atuou como mandante ou visitante. |
| `gols_pro` | INTEGER | Gols marcados pelo clube do registro. |
| `gols_contra` | INTEGER | Gols sofridos pelo clube do registro. |
| `chutes` | REAL | Total de finalizações/chutes realizados pelo clube, quando disponível. |
| `chutes_no_alvo` | REAL | Finalizações direcionadas ao alvo, quando disponíveis. |
| `posse_de_bola` | REAL | Percentual de posse de bola do clube, quando disponível. |
| `passes` | REAL | Quantidade de passes registrada para o clube, quando disponível. |
| `precisao_passes` | REAL | Percentual de precisão dos passes, quando disponível. |
| `faltas` | REAL | Quantidade de faltas cometidas, quando disponível. |
| `cartao_amarelo` | REAL | Quantidade de cartões amarelos recebidos, quando disponível. |
| `cartao_vermelho` | REAL | Quantidade de cartões vermelhos recebidos, quando disponível. |
| `impedimentos` | REAL | Quantidade de impedimentos registrados, quando disponível. |
| `escanteios` | REAL | Quantidade de escanteios obtidos, quando disponível. |
| `pontos` | INTEGER | Pontuação do clube na partida: 3 para vitória, 1 para empate e 0 para derrota. |

## 5. Dicionário da tabela `dim_estadio`

**Descrição:** dimensão com informações padronizadas dos estádios, utilizada para enriquecer os registros das partidas.  
**Chave primária:** `chave_base`.

| Campo | Tipo SQLite | Descrição |
|---|---|---|
| `chave_base` | TEXT | Identificador textual padronizado do estádio, utilizado como chave de relacionamento. |
| `estadio` | TEXT | Nome padronizado do estádio. |
| `uf` | TEXT | Unidade federativa onde o estádio está localizado. |
| `capacidade` | INTEGER | Capacidade de público informada na fonte complementar. |

## 6. Regras de interpretação e qualidade dos dados

- **Granularidade:** `fato_partida` possui uma linha por partida; `fato_clube_partida` possui uma linha por clube em cada partida. Portanto, não se deve interpretar cada linha de `fato_clube_partida` como uma partida distinta.
- **Estatísticas de desempenho:** as estatísticas detalhadas (como posse de bola, chutes, passes e faltas) têm cobertura parcial. A análise dessas variáveis deve considerar somente os registros em que os valores estão disponíveis.
- **Valores ausentes:** valores nulos representam informação não disponível ou não localizada na fonte integrada. Não devem ser interpretados automaticamente como zero.
- **Fonte de gols:** a base de gols não cobre integralmente todo o período histórico. A ausência de correspondência não significa, por si só, que a partida não teve gols.
- **Estádios:** os nomes foram padronizados para permitir o relacionamento entre fontes. Nem todas as partidas possuem correspondência na fonte complementar de estádios; nesses casos, os atributos complementares podem permanecer nulos.
- **Temporada:** a variável `temporada` representa a edição do campeonato. Em situações em que a competição termina no ano seguinte ao início, deve-se preservar a temporada atribuída no tratamento dos dados.

## 7. Fontes de dados

- [Partidas do Campeonato Brasileiro](https://github.com/adaoduque/Brasileirao_Dataset)
- [Estatísticas por clube e partida](https://github.com/adaoduque/Brasileirao_Dataset)
- [Gols das partidas](https://github.com/adaoduque/Brasileirao_Dataset)
- [Lista de estádios de futebol do Brasil — Wikipédia](https://pt.wikipedia.org/wiki/Lista_de_est%C3%A1dios_de_futebol_do_Brasil)

## 8. Observação técnica

Os tipos apresentados correspondem aos tipos declarados na estrutura SQLite. O SQLite utiliza tipagem dinâmica; os tipos indicam a afinidade definida para cada coluna. Os campos numéricos de estatísticas foram definidos como `REAL` para permitir valores decimais e representar dados ausentes como `NULL`.
