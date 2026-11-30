-- criar_keyspace.cql
-- Cria o Keyspace "logistica", que agrupa as tabelas do sistema de
-- gerenciamento de embarques internacionais.

-- O Keyspace e o nivel mais alto de organizacao do Cassandra: define a
-- estrategia de replicacao e agrupa as tabelas (analogo ao database).
-- Identificadores nao levam acento, por isso "logistica".

-- ASTRA DB: o Keyspace e criado pelo dashboard (junto com o banco
-- Projeto_cassandra), pois o Astra gerencia a replicacao. Neste caso,
-- pule este arquivo e use o keyspace "logistica" ja criado.
-- Em um Cassandra proprio (Docker/local), execute o comando abaixo.

CREATE KEYSPACE IF NOT EXISTS logistica
WITH replication = {
  'class': 'SimpleStrategy',
  'replication_factor': 1   -- 1 so para ambiente local; em cluster real use 3
};

-- Em producao com varios datacenters, prefira:
-- WITH replication = {'class': 'NetworkTopologyStrategy', 'dc1': 3};

DESCRIBE KEYSPACE logistica;
