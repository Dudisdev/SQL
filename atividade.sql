-- Na aula de hoje, fizemos uma breve atividade prática com banco de dados. Pegamos um arquivo do GitHub, um script chinook com um banco de dados. Utilizamos SuperBase, site de banco prática de banco de dados. Fizemos alguns códigos simples como "select * from artists". Em uma visão geral, analisamos algumas tabelas e que elas possuem ligações a partir de chave primária e chave estrangeira. Por exemplo: A tabela track se relaciona com a tabela playlist_track a partir de chave primária e estrangeira. A chave primária da tabela track é track_id, que está sendo chamada na tabela playlist_track para indicar um relacionamento muitos para muitos (N:N). Pois uma playlist pode ter várias músicas, e track pode estar em várias playlists.


-- Abaixo, criamos uma tabela clientes, contendo um id como chave primária. Nome e email não podem ser nulos, e email será um valor único. Limite é númerico, tendo um checagem se o limite será maior ou igual a 0.
CREATE TABLE IF NOT EXISTS clientes (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  status VARCHAR(20) DEFAULT 'ativo',
  limite NUMERIC(10, 2) CHECK (limite >= 0),
  criado_em TIMESTAMPTZ DEFAULT NOW()
);

-- Aqui criamos outra tabela chamada autores, tendo um id como chave primária e um nome do tipo caracter e que não pode ter valor nulo.
CREATE TABLE IF NOT EXISTS autores (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100) NOT NULL
);

-- Nesta tabela chamada livros, também contém um id chave primária, titulo e preço também não podem ser nulos. Autor_id é tipo inteiro, e faz referência a tabel autores.
CREATE TABLE IF NOT EXISTS livros (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  preco NUMERIC (10, 2) NOT NULL,
  autor_id INTEGER REFERENCES autores(id) ON DELETE RESTRICT
); 


-- Abaixo tem comando de alterar a tabela livros, adicionando uma nova coluna paginas.
ALTER TABLE livros ADD COLUMN paginas INTEGER;

--Neste comando também altera a tabela livros, o drop remove a coluna paginas.
ALTER TABLE livros DROP COLUMN paginas;

--Aqui também altera a tabela livros, alterando a coluna titulo o declarando tipo caracter.
ALTER TABLE livros ALTER COLUMN titulo TYPE VARCHAR(200);


CREATE TABLE consultas ( --Este é o jeito errado que a tabela está criada
  id INTEGER,
  paciente VARCHAR(100),
  medico VARCHAR(100),
  data_consulta TIMESTAMP,
  valor REAL,
  status VARCHAR (50)
);


CREATE TABLE consultas ( -- Tabela corrigida, contendo chave estrangeira, paciente e médico tendo id, data_consulta contendo datetime, valor tendo tipo decimal e status tendo checagem de agenda e realizada
  id INTEGER PRIMARY KEY,
  paciente_id INTEGER(100),
  medico_id INTEGER(100),
  data_consulta DATETIME,
  valor DECIMAL (10, 2),
  status VARCHAR (50) CHECK (STATUS IN 'agenda', 'realizada')

  FOREIGN KEY (paciente_id)
  FOREIGN KEY (medico_id)
);


CREATE TABLE IF NOT EXISTS artistas_caju ( --Aqui criamos uma tabela de artista, contendo um id como chave primária e nome
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100)
  artista_id INT
);

CREATE TABLE IF NOT EXISTS albuns_caju ( -- Tabela de albuns, contendo a chave estrangeira da tabela artistas para fazer relação entre elas
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  preco DECIMAL(10,2),
  artista_id INT,
  FOREIGN KEY (artista_id) REFERENCES artistas_caju(id)
);

CREATE TABLE IF NOT EXISTS faixas_caju ( -- Tabela de faixas (músicas), contendo duração e chave estrangeira da tabela album para fazer relação entre elas
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  duracao INT,
  album_id INT,
  FOREIGN KEY (album_id) REFERENCES albuns_caju(id)
);

INSERT INTO artistas_caju (nome) VALUES -- Inserir nome de artistas
('Michael Jackson'),
('Taylor Swift'),
('BTS'),
('CHVRCHES'),
('Nirvana');

INSERT INTO albuns_caju (nome, preco, artista_id) VALUES -- Inserir nome do album e preço
('Bad', 200, 1),
('Thriller', 250, 1),
('1989', 300, 2),
('Red', 280, 2);

INSERT INTO faixas_caju (nome, duracao, album_id) VALUES -- Inserir nome da música e preço
('Bad', 210, 1),
('Smooth Criminal', 250, 1),
('Style', 230, 3);


SELECT first_name AS nome, last_name AS sobrenome, country AS pais FROM customer

WHERE country IN ('Brazil', 'Canada', 'France')

ORDER BY last_name ASC;

SELECT TOTAL FROM invoice
ORDER BY total DESC

SELECT name, milliseconds FROM track
WHERE milliseconds BETWEEN 24000 and 36000
ORDER BY milliseconds asc

SELECT COUNT (*) FROM track WHERE composer IS NULL

SELECT sum (TOTAL) AS faturamento_total, AVG (TOTAL) AS ticket_medio, MAX (TOTAL) FROM invoice;


SELECT genre_id AS genero, COUNT (track_id) AS total_de_faixas FROM track GROUP BY genero
HAVING COUNT (*) > 10
ORDER BY genero

SELECT * FROM genre
WHERE genre_id = 1

SELECT "BillingCountry"
COUNT("Invoiceld") AS "TotalFaturas",
SUM ("Total") AS "FaturamentoTotal",
ROUND (AVG("Total"), 2) AS "TicketMedio"
FROM "Invoice"
WHERE "BillingCountry" IN ('Germany', 'France', 'UK')
GROUP BY "BillingCountry"
HAVING SUM ("Total") > 100
ORDER BY "FaturamentoTotal" DESC;


SELECT genre_id AS genero, COUNT (track_id) AS total_de_faixas FROM track GROUP BY genero
ORDER BY total_de_faixas DESC

SELECT MAX (genre_id) AS MaiorValor FROM genre


SELECT genre_id AS genero, COUNT (track_id) AS total_de_faixas FROM track
GROUP BY genero
HAVING COUNT (track_id) > 100 

SELECT customer_id AS cliente, COUNT (invoice_id) AS fatura FROM invoice
GROUP BY cliente
HAVING COUNT (invoice_id) > 5
ORDER BY cliente DESC


SELECT COUNT (*) FROM customer

WHERE country = 'Brazil' 

SELECT track_id FROM invoice_line
WHERE unit_price <= 5

WHERE milliseconds BETWEEN 20000  and 30000


select
  unit_price, count (*) as total_faixas
from
  track
group by
  unit_price
order by
  unit_price asc;


### Query 7

> O time de catálogo quer saber quantas faixas cada álbum tem. Mostre o `album_id` e o total de faixas, apenas álbuns com **mais de 10 faixas**. Ordene do álbum com mais faixas para o com menos.

```sql
select
  album_id,
  count(track_id) as total_faixas
from
  track
having
  count(track_id) > 10
order by
  total_faixas asc;
```

select
  album_id as album, count(track_id) as total_faixas
from
  track
-- o erro está na questão de que para ter having precisa de group pra agregração
having
  count(track_id) > 10
order by
  total_faixas asc;

  select
  album_id as album, count(track_id) as total_faixas
from
  track
group by 
  album_id
having
  count(track_id) > 10
order by
  total_faixas asc;


---

### Query 8

> O time financeiro quer saber quantas faixas existem em cada faixa de preço. Mostre o `unit_price` e a contagem. Ordene do preço mais alto para o mais baixo.

```sql
select
  count(*) as total_faixas
from
  track
group by
  unit_price
order by
  unit_price desc;
```

select
 count (*) as total_faixas --precisa mostrar o preço
from
  track
group by
  unit_price
order by
  unit_price asc;


  select
  unit_price, count (*) as total_faixas 
from
  track
group by
  unit_price
order by
  unit_price asc;