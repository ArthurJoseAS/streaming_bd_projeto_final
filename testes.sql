--1: bases
SELECT * FROM conta;
SELECT * FROM perfil;
SELECT * FROM filme;
SELECT * FROM assistir_filme;
SELECT * FROM serie;
SELECT * FROM temporada;
SELECT * FROM episodio;
SELECT * FROM assistir_episodio;

--2: seleciona contas premium e mostra cpf
SELECT cpf FROM conta 
WHERE plano = premium;

--3: seleciona contas premium e mostra o perfil delas
SELECT p.nome FROM perfil AS p
JOIN conta AS c ON p.id_c = c.cpf
WHERE c.plano = 'Premium';

--4: Todos os perfis de uma conta específica (por CPF)
SELECT nome, idade FROM perfil
WHERE id_c = '12345678901';

--5: Filmes de um gênero específico:
SELECT titulo, classificacao FROM filme
WHERE genero = 'Acao';

--6: Nome do perfil + título do filme que ele assistiu
SELECT p.nome, f.titulo, af.data_view FROM assistir_filme af
JOIN perfil p  ON af.id_p = p.id_p
JOIN filme  f  ON af.id_filme = f.id;

--7: Perfis que assistiram episódios de “Stranger Things”
SELECT DISTINCT p.nome FROM assistir_episodio ae
JOIN episodio  e ON ae.id_epi = e.id
JOIN temporada t ON e.id_temp = t.id
JOIN serie     s ON t.id_serie = s.id_serie
JOIN perfil    p ON ae.id_p = p.id_p
WHERE s.nome = 'Stranger Things';

--8: Todas as séries e, se existir, suas temporadas
SELECT s.nome, t.numero FROM serie s
LEFT JOIN temporada t ON t.id_serie = s.id_serie
ORDER BY s.nome, t.numero;

--9: Quantos perfis cada conta possui
SELECT id_c AS cpf_conta, COUNT(*) AS qtd_perfis FROM perfil
GROUP BY id_c;

--10: Quantos filmes cada perfil assistiu:
SELECT p.nome, COUNT(*) AS qtd_filmes FROM assistir_filme af
JOIN perfil p ON af.id_p = p.id_p
GROUP BY p.nome;

--11: Quantos episódios existem por temporada
SELECT id_temp, COUNT(*) AS qtd_episodios FROM episodio
GROUP BY id_temp;
 
 --12: Contas com mais de 1 perfil
SELECT id_c AS cpf_conta, COUNT(*) AS qtd_perfis FROM perfil
GROUP BY id_c
HAVING COUNT(*) > 1;

--13: Perfis que assistiram mais de 1 filmes
SELECT p.nome, COUNT(*) AS qtd_filmes FROM assistir_filme af
JOIN perfil p ON af.id_p = p.id_p
GROUP BY p.nome
HAVING COUNT(*) > 1;

--14: Criando uma visao para relacionar planos e perfis
CREATE VIEW v_perfil_plano AS SELECT p.id_p, p.nome, c.plano FROM perfil p
JOIN conta c ON p.id_c = c.cpf;
SELECT * FROM v_perfil_plano;

--15: Perfis que começam com a letra 'A'
SELECT * FROM perfil
WHERE nome LIKE 'A%';

