-- Consultas do banco dados/projeto.db (Grupo 10 - Brasileirão)
-- Tabelas: dim_estadio, fato_partida, fato_clube_partida


-- Q1
-- Q1 (qualidade de dados: chaves sem par)
-- Quais arenas do Brasileirão não têm estádio correspondente na tabela da Wikipédia?
-- LEFT JOIN + IS NULL na tabela da direita encontra as chaves sem par.
SELECT p.chave_base AS arena, COUNT(*) AS partidas
FROM fato_partida p
LEFT JOIN dim_estadio e ON e.chave_base = p.chave_base
WHERE e.chave_base IS NULL
GROUP BY p.chave_base
ORDER BY partidas DESC
LIMIT 10;


-- Q2
-- Q2 (qualidade de dados: nulos, com strftime)
-- Em cada ano, quantas linhas de clube ficaram sem estatística real (chutes nulos)?
-- COUNT(*) - COUNT(coluna) conta os nulos; strftime tira o ano da data (texto AAAA-MM-DD).
SELECT strftime('%Y', p.data) AS ano,
       COUNT(*) AS linhas,
       COUNT(*) - COUNT(c.chutes) AS sem_estatistica,
       ROUND(100.0 * (COUNT(*) - COUNT(c.chutes)) / COUNT(*), 1) AS pct_sem_estatistica
FROM fato_clube_partida c
JOIN fato_partida p ON p.id = c.partida_id
GROUP BY ano
ORDER BY ano;


-- Q3
-- Q3 (JOIN entre 3 tabelas)
-- Nos estádios com capacidade conhecida e pelo menos 100 jogos: quantos jogos, média de gols
-- por jogo e média de chutes do mandante (fato_partida + dim_estadio + fato_clube_partida).
-- AVG ignora nulos, então a média de chutes só usa jogos com estatística real.
SELECT e.estadio, e.uf, e.capacidade,
       COUNT(*) AS jogos,
       ROUND(AVG(p.total_gols), 2) AS media_gols,
       ROUND(AVG(c.chutes), 1) AS media_chutes_mandante
FROM fato_partida p
JOIN dim_estadio e ON e.chave_base = p.chave_base
JOIN fato_clube_partida c ON c.partida_id = p.id AND c.mando = 'mandante'
GROUP BY e.estadio, e.uf, e.capacidade
HAVING COUNT(*) >= 100
ORDER BY jogos DESC
LIMIT 10;


-- Q4
-- Q4 (GROUP BY com HAVING)
-- Quais temporadas têm pelo menos 380 partidas registradas, e quantos gols por jogo tiveram?
-- HAVING filtra grupos depois do GROUP BY (WHERE filtraria linhas antes).
-- Uma temporada com menos de 380 jogos fica de fora: é um sinal de partida faltando.
SELECT temporada,
       COUNT(*) AS partidas,
       SUM(total_gols) AS gols,
       ROUND(AVG(total_gols), 2) AS media_gols
FROM fato_partida
GROUP BY temporada
HAVING COUNT(*) >= 380
ORDER BY temporada;


-- Q5
-- Q5 (CASE WHEN)
-- Quantas partidas há em cada faixa de gols (criada com CASE WHEN) e qual o percentual do total?
SELECT CASE WHEN total_gols <= 1 THEN '0 a 1 gol'
            WHEN total_gols <= 3 THEN '2 a 3 gols'
            ELSE '4 ou mais gols' END AS faixa_de_gols,
       COUNT(*) AS partidas,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM fato_partida), 1) AS pct_partidas
FROM fato_partida
GROUP BY faixa_de_gols
ORDER BY MIN(total_gols);


-- Q6
SELECT
    CASE
        WHEN mandante_placar > visitante_placar THEN 'Vitoria do mandante'
        WHEN mandante_placar < visitante_placar THEN 'Vitoria do visitante'
        ELSE 'Empate'
    END AS resultado,
    COUNT(*) AS partidas,
    ROUND(100.0 * COUNT(*) /
          (SELECT COUNT(*) FROM fato_partida), 2) AS percentual
FROM fato_partida
GROUP BY resultado
ORDER BY
    CASE resultado
        WHEN 'Vitoria do mandante' THEN 1
        WHEN 'Empate' THEN 2
        ELSE 3
    END;


-- Q7
SELECT
    CASE
        WHEN pontos = 3 THEN 'Vitoria'
        WHEN pontos = 1 THEN 'Empate'
        ELSE 'Derrota'
    END AS resultado,
    COUNT(*) AS registros,
    ROUND(AVG(posse_de_bola), 2) AS posse_media
FROM fato_clube_partida
WHERE posse_de_bola IS NOT NULL
GROUP BY resultado
ORDER BY
    CASE resultado
        WHEN 'Vitoria' THEN 1
        WHEN 'Empate' THEN 2
        ELSE 3
    END;



-- Q8
SELECT
    CASE
        WHEN pontos = 3 THEN 'Vitoria'
        WHEN pontos = 1 THEN 'Empate'
        ELSE 'Derrota'
    END AS resultado,
    COUNT(*) AS registros,
    ROUND(AVG(chutes), 2) AS media_chutes,
    ROUND(AVG(chutes_no_alvo), 2) AS media_chutes_no_alvo,
    ROUND(
        AVG(
            100.0 * chutes_no_alvo /
            NULLIF(chutes, 0)
        ), 2
    ) AS precisao_finalizacoes_pct
FROM fato_clube_partida
WHERE chutes IS NOT NULL
  AND chutes_no_alvo IS NOT NULL
  AND chutes > 0
GROUP BY resultado
ORDER BY
    CASE resultado
        WHEN 'Vitoria' THEN 1
        WHEN 'Empate' THEN 2
        ELSE 3
    END;
