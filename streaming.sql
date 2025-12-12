DROP TABLE IF EXISTS assistir_episodio CASCADE;
DROP TABLE IF EXISTS assistir_filme CASCADE;
DROP TABLE IF EXISTS episodio CASCADE;
DROP TABLE IF EXISTS temporada CASCADE;
DROP TABLE IF EXISTS serie CASCADE;
DROP TABLE IF EXISTS filme CASCADE;
DROP TABLE IF EXISTS perfil CASCADE;
DROP TABLE IF EXISTS conta CASCADE;

-- CONTA
CREATE TABLE conta (
    cpf    TEXT        NOT NULL,
    email  TEXT        NOT NULL UNIQUE,
    senha  TEXT        NOT NULL,
    plano  TEXT        NOT NULL,
    CONSTRAINT pk_conta PRIMARY KEY (cpf)
);

INSERT INTO conta (cpf, email, senha, plano) VALUES
  ('12345678901', 'alice@example.com',  'hash_senha_1', 'Basico'),
  ('23456789012', 'bob@example.com',    'hash_senha_2', 'Padrao'),
  ('34567890123', 'carol@example.com',  'hash_senha_3', 'Premium'),
  ('45678901234', 'david@example.com',  'hash_senha_4', 'Premium'),
  ('56789012345', 'erin@example.com',   'hash_senha_5', 'Basico');

-- PERFIL
CREATE TABLE perfil (
    id_p   SERIAL PRIMARY KEY,
    nome   TEXT    NOT NULL,
    idade  INTEGER NOT NULL,
    id_c   TEXT    NOT NULL,
    CONSTRAINT fk_perfil_conta
        FOREIGN KEY (id_c) REFERENCES conta (cpf)
);

INSERT INTO perfil (nome, idade, id_c) VALUES
  ('Alice Kids',   10, '12345678901'),
  ('Alice Adulto', 25, '12345678901'),
  ('Bob',          30, '23456789012'),
  ('Carol',        22, '34567890123'),
  ('Carol Kids',    8, '34567890123');

-- FILME
CREATE TABLE filme (
    id      SERIAL PRIMARY KEY,
    titulo  TEXT NOT NULL,
    genero  TEXT NOT NULL,
    classificacao TEXT
);

INSERT INTO filme (titulo, genero, classificacao) VALUES
  ('Matrix', 'Acao', '16'),
  ('Toy Story','Infantil', 'L'),
  ('O Senhor dos Aneis','Ficcao cientifica', '12');

-- HISTORICO FILME
CREATE TABLE assistir_filme (
    id           SERIAL PRIMARY KEY,
    id_p         INTEGER NOT NULL,
    id_filme     INTEGER NOT NULL,
    tempo_assistido INTEGER,
    data_view       TEXT,
    FOREIGN KEY (id_p)     REFERENCES perfil (id_p),
    FOREIGN KEY (id_filme) REFERENCES filme (id)
);

INSERT INTO assistir_filme (id_p, id_filme, tempo_assistido, data_view) VALUES
  (3, 1, 120, '2025-01-10 20:00'),
  (1, 2,  90, '2025-01-11 15:00'),
  (2, 3, 180, '2025-01-12 21:30'),
  (2, 1, 120, '2025-01-10 20:00');

-- SERIE
CREATE TABLE serie (
    id_serie    SERIAL PRIMARY KEY,
    nome        TEXT    NOT NULL,
    genero      TEXT    NOT NULL,
    class_idade INTEGER
);

INSERT INTO serie (nome, genero, class_idade) VALUES
  ('Stranger Things', 'Suspense', 16),
  ('Peppa Pig',       'Infantil', 0),
  ('Breaking Bad',    'Ficcao científica', 18),
  ('Naruto', 'Infantil', 6);

-- TEMPORADA
CREATE TABLE temporada (
    id        SERIAL PRIMARY KEY,
    numero    INTEGER NOT NULL,
    id_serie  INTEGER NOT NULL,
    CONSTRAINT fk_temp_serie
        FOREIGN KEY (id_serie) REFERENCES serie (id_serie)
);

INSERT INTO temporada (numero, id_serie) VALUES
  (1, 1),
  (2, 1),
  (1, 2),
  (1, 3),
  (2, 3);

-- EPISODIO
CREATE TABLE episodio (
    id       SERIAL PRIMARY KEY,
    titulo   TEXT NOT NULL,
    duracao  INTEGER,
    id_temp  INTEGER,
    FOREIGN KEY (id_temp) REFERENCES temporada (id)
);

INSERT INTO episodio (titulo, duracao, id_temp) VALUES
  ('ST T1E1 - Piloto',     50, 1),
  ('ST T1E2 - Mistérios',  48, 1),
  ('ST T2E1 - Volta',      52, 2),
  ('Peppa T1E1 - Lama',    10, 3),
  ('BB T1E1 - Começo',     55, 4),
  ('BB T2E1 - Consequências', 58, 5);


-- HISTORICO EPISODIO
CREATE TABLE assistir_episodio (
    id             SERIAL PRIMARY KEY,
    id_p           INTEGER NOT NULL,
    id_epi         INTEGER NOT NULL,
    tempo_assistido INTEGER,
    data_view       TEXT,
    FOREIGN KEY (id_p)   REFERENCES perfil (id_p),
    FOREIGN KEY (id_epi) REFERENCES episodio (id)
);

INSERT INTO assistir_episodio (id_p, id_epi, tempo_assistido, data_view) VALUES
  (1, 1, 50, '2025-02-01 19:00'),  -- Alice Kids viu ST T1E1
  (1, 2, 48, '2025-02-02 19:00'),  -- Alice Kids viu ST T1E2
  (2, 3, 52, '2025-02-03 21:00'),  -- Alice Adulto viu ST T2E1
  (1, 4, 10, '2025-02-04 10:00'),  -- Alice Kids viu Peppa
  (3, 5, 55, '2025-02-05 22:00'),  -- Bob viu BB T1E1
  (3, 6, 58, '2025-02-06 22:30');  -- Bob viu BB T2E1
  
SELECT * FROM conta;
SELECT * FROM perfil;
SELECT * FROM filme;
SELECT * FROM assistir_filme;
SELECT * FROM serie;
SELECT * FROM temporada;
SELECT * FROM episodio;
SELECT * FROM assistir_episodio;



