> O time financeiro quer saber quantas faixas existem em cada faixa de preço. Mostre o `unit_price` e a contagem. Ordene do preço mais alto para o mais baixo.


select
  count(*) as total_faixas
from
  track
group by
  unit_price
order by
  unit_price desc;


select
 count (*) as total_faixas 
from
  track
group by
  unit_price
-- A consulta está agrupando os dados por unit_price, mas a coluna unit_price não está sendo exibida no select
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

-- Foi adicionada a coluna unit_price ao select, permitindo visualizar cada faixa de preço junto com sua quantidade de registros

--Para chegar a conclusão do que estava errado na primeira tabela, eu analisei que o unit_price não foi consultado primeiramente e o group by utilizava essa coluna sem o select