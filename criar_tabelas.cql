-- Keyspace "logistica".
-- Query-Driven Modeling: primeiro as consultas, depois as tabelas.
--   Q1: buscar um embarque pelo identificador
--   Q2: listar embarques de um porto de destino
--   Q3: listar embarques de um exportador
--   Q4: listar embarques com determinado status

-- Desnormalizacao: as quatro tabelas guardam as mesmas colunas. O que
-- muda e a Partition Key, escolhida conforme o filtro da consulta.
-- Assim cada leitura acessa UMA particao, sem JOIN e sem varrer o cluster.

-- Q1: Partition Key = id_embarque (cada embarque e sua propria particao)
CREATE TABLE IF NOT EXISTS logistica.embarques_por_id (
  id_embarque    uuid,
  exportador     text,
  porto_origem   text,
  porto_destino  text,
  tipo_conteiner text,
  status         text,
  PRIMARY KEY (id_embarque)
);

-- Q2: Partition Key = porto_destino; Clustering Key = id_embarque
CREATE TABLE IF NOT EXISTS logistica.embarques_por_destino (
  porto_destino  text,
  id_embarque    uuid,
  exportador     text,
  porto_origem   text,
  tipo_conteiner text,
  status         text,
  PRIMARY KEY ((porto_destino), id_embarque)
);

-- Q3: Partition Key = exportador; Clustering Key = id_embarque
CREATE TABLE IF NOT EXISTS logistica.embarques_por_exportador (
  exportador     text,
  id_embarque    uuid,
  porto_origem   text,
  porto_destino  text,
  tipo_conteiner text,
  status         text,
  PRIMARY KEY ((exportador), id_embarque)
);

-- Q4: Partition Key = status; Clustering Key = id_embarque
CREATE TABLE IF NOT EXISTS logistica.embarques_por_status (
  status         text,
  id_embarque    uuid,
  exportador     text,
  porto_origem   text,
  porto_destino  text,
  tipo_conteiner text,
  PRIMARY KEY ((status), id_embarque)
);

DESCRIBE TABLES;
