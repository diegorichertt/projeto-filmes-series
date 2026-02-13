-- Consulta as tabelas.
SELECT * FROM filmes;
SELECT * FROM series;

-- Todos os filmes em ordem alfabética.
SELECT * FROM filmes ORDER BY titulo ASC;

-- Todos os filmes com bilheteria acima de US$ 500 milhões.
SELECT * FROM filmes 
WHERE bilheteria >= 500000000.00;

-- Os IDs, nomes, anos de lançamento, gêneros, número de temporadas e episódios, avaliações e situações das séries, ordenadas da mais recente para a mais antiga.
SELECT 
    id,
    titulo,
    ano,
    genero,
    temporadas,
    episodios,
    avaliacao,
    situacao
FROM series
ORDER BY ano DESC;

-- Todas as séries já finalizadas ordenadas da melhor avaliação para a pior.
SELECT 
    id,
    titulo,
    ano,
    genero,
    temporadas,
    episodios,
    avaliacao,
    situacao
FROM series
WHERE situacao = 'Finalizada'
ORDER BY avaliacao DESC;

-- Todos os filmes lançados antes dos anos 2000.
SELECT * FROM filmes 
WHERE ano < 2000;

-- Os títulos, anos de lançamento, gênero e avaliação dos filmes ordenados por sua avaliação pela crítica.
SELECT 
    titulo,
    ano,
    genero,
    avaliacao
FROM filmes
ORDER BY avaliacao DESC;

-- A média de avaliação entre os filmes de até 2 horas e a média de avaliação dos filmes de mais de 2 horas (em colunas separadas).
SELECT
    AVG(avaliacao) FILTER (WHERE duracao <= 120) AS media_ate_2h,
    AVG(avaliacao) FILTER (WHERE duracao > 120)  AS media_acima_2h
FROM filmes;

-- Os nomes, anos de lançamento e avaliações dos filmes ordenados pelo lucro obtido, além do próprio lucro obtido (considere lucro como bilheteria - custo).
SELECT
    titulo,
    ano,
    avaliacao,
    (bilheteria - custo) AS lucro
FROM filmes
ORDER BY lucro DESC;








