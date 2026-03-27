-- 1. Selecione apenas os compositores e o identificador
SELECT id, compositor FROM musicas;

-- 2. Composições e tempo maior que 4 minutos (240 segundos)
SELECT composicao, tempo FROM musicas WHERE tempo > 240;

-- 3. Compositores e composições com IDs entre 47 e 123
SELECT compositor, composicao FROM musicas WHERE id BETWEEN 47 AND 123;

-- 4. Compositor não nulo, tempo < 5min (300s) e compositor diferente de Bach
SELECT * FROM musicas 
WHERE compositor IS NOT NULL 
  AND tempo < 300 
  AND compositor <> 'Bach';

-- 5. Composições e tempo onde o compositor seja Mozart ou Bach
SELECT composicao, tempo FROM musicas WHERE compositor IN ('Mozart', 'Bach');

-- 6. Todos os registros ordenados pelo ID em ordem decrescente
SELECT * FROM musicas ORDER BY id DESC;

-- 7. Todos os registros ordenados pelo tempo (do maior para o menor)
SELECT * FROM musicas ORDER BY tempo DESC;

-- 8. As 5 composições mais rápidas
SELECT * FROM musicas ORDER BY tempo ASC LIMIT 5;

-- 9. As 10 composições mais demoradas
SELECT * FROM musicas ORDER BY tempo DESC LIMIT 10;

-- 10. 10 registros com menor tempo, pulando os 5 primeiros (Offset)
SELECT * FROM musicas ORDER BY tempo ASC LIMIT 10 OFFSET 5;

-- 11. Paginação (Página 4, 10 por página): Limite 10, Pula 30 (10*3)
SELECT * FROM musicas LIMIT 10 OFFSET 30;

-- 12. Paginação (Página 6, 12 por página): Limite 12, Pula 60 (12*5)
SELECT * FROM musicas LIMIT 12 OFFSET 60;

-- 13. Compositores únicos e não nulos
SELECT DISTINCT compositor FROM musicas WHERE compositor IS NOT NULL;

-- 14. Compositores e composições sem repetição
SELECT DISTINCT compositor, composicao FROM musicas;

-- 15. Compositor começando exatamente com 'Bra' (Case-sensitive)
SELECT * FROM musicas WHERE compositor LIKE 'Bra%';

-- 16. Ritmo terminando exatamente com 'troppo'
SELECT * FROM musicas WHERE ritmo LIKE '%troppo';

-- 17. Composição contendo 'quartet' (Independente de maiúscula/minúscula)
-- Nota: ILIKE é usado no PostgreSQL para busca insensível a caixa.
SELECT * FROM musicas WHERE composicao ILIKE '%quartet%';

-- 18. Composição que NÃO possua 'quintet' (Independente de maiúscula/minúscula)
SELECT * FROM musicas WHERE composicao NOT ILIKE '%quintet%';