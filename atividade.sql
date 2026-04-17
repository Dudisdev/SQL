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