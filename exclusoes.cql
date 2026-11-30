-- exclusoes.cql
-- Remove embarques.

-- Como os dados estao duplicados, o embarque precisa ser removido das
-- QUATRO tabelas. O DELETE exige a chave primaria completa de cada
-- tabela, entao e preciso conhecer exportador, porto de destino e
-- status do embarque (as Partition Keys das outras tabelas).

-- Obs.: o Cassandra nao apaga na hora: registra um "tombstone"
-- (marcador de exclusao) que e removido depois, na compactacao.

-- Embarque 6: Têxtil Norte | Itajaí -> Los Angeles | 40ft | Em trânsito
BEGIN BATCH
  DELETE FROM logistica.embarques_por_id
    WHERE id_embarque = a0000000-0000-0000-0000-000000000006;

  DELETE FROM logistica.embarques_por_destino
    WHERE porto_destino = 'Los Angeles'
      AND id_embarque = a0000000-0000-0000-0000-000000000006;

  DELETE FROM logistica.embarques_por_exportador
    WHERE exportador = 'Têxtil Norte'
      AND id_embarque = a0000000-0000-0000-0000-000000000006;

  DELETE FROM logistica.embarques_por_status
    WHERE status = 'Em trânsito'
      AND id_embarque = a0000000-0000-0000-0000-000000000006;
APPLY BATCH;

-- Verificacao: nenhuma das consultas deve retornar o embarque 6
SELECT * FROM logistica.embarques_por_id
WHERE id_embarque = a0000000-0000-0000-0000-000000000006;
SELECT * FROM logistica.embarques_por_exportador WHERE exportador = 'Têxtil Norte';

-- Apagar todas as linhas de uma particao (todos os embarques de um
-- exportador) so na tabela dele. Cuidado: as outras tabelas ficariam
-- com as copias, entao em um sistema real tambem seriam limpas.
-- DELETE FROM logistica.embarques_por_exportador WHERE exportador = 'Têxtil Norte';

-- Limpar uma tabela inteira (use so para reiniciar o ambiente de teste):
-- TRUNCATE logistica.embarques_por_id;
-- TRUNCATE logistica.embarques_por_destino;
-- TRUNCATE logistica.embarques_por_exportador;
-- TRUNCATE logistica.embarques_por_status;

-- Remover tudo (tabelas e keyspace), se quiser recomecar:
-- DROP TABLE logistica.embarques_por_id;
-- DROP TABLE logistica.embarques_por_destino;
-- DROP TABLE logistica.embarques_por_exportador;
-- DROP TABLE logistica.embarques_por_status;
-- DROP KEYSPACE logistica;
