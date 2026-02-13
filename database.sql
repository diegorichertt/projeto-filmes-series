CREATE DATABASE db_filmes_series;


CREATE TABLE filmes (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    diretor VARCHAR(150) NOT NULL,
    ano INT NOT NULL,
    genero VARCHAR(50),
    duracao INT,
    avaliacao NUMERIC(3,1),
    bilheteria NUMERIC(15,2),
    custo NUMERIC(15,2)
);


CREATE TABLE series (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    criador VARCHAR(200) NOT NULL,
    ano INT NOT NULL,
    genero VARCHAR(50),
    temporadas INT,
    episodios INT,
    avaliacao NUMERIC(3,1),
    canal VARCHAR(100),
    situacao VARCHAR(50)
);


