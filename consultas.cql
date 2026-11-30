-- consultas.cql
-- Uma consulta para cada tabela. O filtro (WHERE) e SEMPRE a Partition
-- Key da tabela: o Cassandra aplica o hash na chave, descobre o no
-- responsavel e le so aquela particao.

-- Q1: buscar um embarque pelo identificador
SELECT * FROM logistica.embarques_por_id
WHERE id_embarque = a0000000-0000-0000-0000-000000000001;

-- Q2: embarques com destino a Roterdã
SELECT * FROM logistica.embarques_por_destino
WHERE porto_destino = 'Roterdã';

-- Q3: embarques de um exportador
SELECT * FROM logistica.embarques_por_exportador
WHERE exportador = 'Exportadora Sul';

-- Q4: embarques com status "Em trânsito"
SELECT * FROM logistica.embarques_por_status
WHERE status = 'Em trânsito';

-- Dentro de uma particao, a Clustering Key permite refinar a busca:
SELECT * FROM logistica.embarques_por_destino
WHERE porto_destino = 'Roterdã'
  AND id_embarque = a0000000-0000-0000-0000-000000000003;


-- CONTRASTE (demonstracao): filtro que NAO e Partition Key.
-- Descomente para mostrar que o Cassandra recusa a consulta
-- (InvalidRequest: "Cannot execute this query as it might involve data
-- filtering"). Sem Partition Key ele precisaria varrer todos os nos.
-- Por isso existe uma tabela por consulta.

-- SELECT * FROM logistica.embarques_por_id WHERE exportador = 'Agro Brasil';

-- ALLOW FILTERING forca a execucao, mas varre varias particoes. E o que
-- o modelo busca evitar; nao use em producao com muitos dados.
-- SELECT * FROM logistica.embarques_por_id
-- WHERE exportador = 'Agro Brasil' ALLOW FILTERING;
