-- Resposta da primeira pergunta:
select id,compositor 
from musicas

-- Resposta da segunda pergunta:
select composicao, tempo 
from musicas 
where tempo > 240

-- Resposta da terceira pergunta:
select compositor, composicao, id
from musicas
where id between 48 and 122

-- Resposta da quarta pergunta:
select * from musicas
where compositor is not null and compositor != 'Bach' and tempo < 300

-- Resposta da quinta pergunta:
select composicao, tempo
from musicas
where compositor = 'Mozart' or compositor = 'Bach'

-- Resposta da sexta pergunta:
select * from musicas
order by id desc

-- Resposta da sétima pergunta:
select * from musicas
order by tempo desc

-- Resposta da oitava pergunta:
select * from musicas
order by tempo asc
limit 5

-- Resposta da nona pergunta:
select * from musicas
order by tempo desc
limit 10

-- Resposta da décima pergunta:
select * from musicas
order by tempo asc
limit 10 offset 5

-- Resposta da décima primeira pergunta:
select * from musicas
order by id
limit 10 offset 30

-- Resposta da décima segunda pergunta:
select * from musicas
order by id
limit 12 offset 60

-- Resposta da décima terceira pergunta:
SELECT DISTINCT compositor
FROM musicas
WHERE compositor IS NOT NULL

-- Resposta da décima quarta pergunta:
select distinct compositor, composicao
from musicas

-- Resposta da décima quinta pergunta:
SELECT * FROM musicas
WHERE compositor LIKE 'Bra%';

-- Resposta da décima sexta pergunta:
SELECT * FROM musicas
where ritmo like '%troppo'

-- Resposta da décima sétima pergunta:
SELECT * FROM musicas
WHERE LOWER(composicao) LIKE '%quartet%';

-- Resposta da décima oitava pergunta:
SELECT * FROM musicas
WHERE LOWER(composicao) NOT LIKE '%quintet%';