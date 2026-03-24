CREATE DATABASE livraria;

USE livraria;

CREATE TABLE LIVROS(
	livro VARCHAR(100),
	autor VARCHAR(100),
	sexo CHAR(1),
	paginas INT(5),
	editora VARCHAR(30),
	valor FLOAT(10,2),
	estado CHAR(2),
	ano INT(4)
);

INSERT INTO livros (livro, autor, sexo, paginas, editora, preco, estado, ano)
VALUES
('Cavaleiro Real','Ana Claudia','F',465,'Atlas','49.9','RJ',2009),
('SQL para Leigos','Joao Nunes','M',450,'Addison',98,'SP',2018),
('Receitas Caseiras','Celia Tavares','F',210,'Atlas',45,'RJ',2008),
('Pessoas Efetivas','Eduardo Santos','M',390,'Beta',78.99,'RJ',2018),
('Habitos Saudaveis','Eduardo Santos','M',630,'Beta',150.98,'RJ',2019),
('A Casa Marrom','Hermes Macedo','M',250,'Bubba',60,'MG',2016),
('Estacio Querido','Geraldo Francisco','M',310,'Insignia',100,'ES',2015),
('Pra Sempre Amigas','Leda Silva','F',510,'Insignia',78.98,'ES',2011),
('Copas Inesqueciveis','Marco Alcantara','M',200,'Larson',130.98,'RS',2018),
('O Poder da Mente','Clara Mafra','F',120,'Continental',56.58,'SP',2017);

-- ==========================
-- CONSULTAS BÁSICAS
-- ==========================

-- Listar todos os dados
SELECT * FROM livros;

-- Listar nome do livro e editora
SELECT livro, editora FROM livros;

-- ==========================
-- FILTROS
-- ==========================

-- Listar nome dos livros e a UF dos livros publicados por autores do sexo masculino
SELECT livro, estado FROM livros
WHERE sexo = 'M';

-- Listar nome dos livros e o número de páginas dos livros publicados por autores do sexo masculino
SELECT livro, paginas FROM livros
WHERE sexo = 'F';

/* Valores dos livros das editoras de sao paulo */
SELECT livro, valor FROM livros
WHERE estado = 'SP';

-- Listar dados dos autores do sexo masculino que tiveram livros publicados por SP ou RJ
SELECT autor, sexo, estado FROM livros
WHERE sexo = 'M' AND (estado = 'SP' OR estado = 'RJ');

-- ==========================
-- ANÁLISE DE DADOS
-- ==========================

-- Média de preços
SELECT AVG(valor) AS media_preco FROM livros;

-- Total de Livros
SELECT COUNT(*) AS total_livros FROM livros;

-- Livros por estado
SELECT estado, COUNT(*) AS total
FROM livros
GROUP BY estado;

-- Livros por sexo
SELECT sexo, COUNT(*) AS total
FROM livros
GROUP BY sexo;

-- Livro mais caro
SELECT MAX(valor) AS maior_preco FROM livros;

-- Livro mais barato
SELECT MIN(valor) AS menor_preco FROM livros;

