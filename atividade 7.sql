> O time de catálogo quer saber quantas faixas cada álbum tem. Mostre o `album_id` e o total de faixas, apenas álbuns com **mais de 10 faixas**. Ordene do álbum com mais faixas para o com menos.


select
  album_id,
  count(track_id) as total_faixas
from
  track
having
  count(track_id) > 10
order by
  total_faixas asc;


select
  album_id as album, count(track_id) as total_faixas
from
  track
-- having está sendo usada sem um group by, que é utilizado para filtrar resultados de funções de agregação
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
  
-- Foi adicionada group by album_id, permitindo agrupar as faixas por álbum

--Percebi o erro pois a consulta usa count(track_id) junto com album_id, mas não possui grpup by. E tambem o having só pode ser utilizado após agrupar. Então foi necessário adicionar group by album_id para que a agregação funcione bem