-- atualizacoes.cql
-- Atualiza o status de embarques.

-- Por causa da desnormalizacao, a atualizacao tambem precisa ser
-- replicada nas quatro tabelas. Ha uma diferenca importante:
--   * embarques_por_id, _destino e _exportador: "status" e coluna comum,
--     entao basta UPDATE.
--   * embarques_por_status: "status" e a PARTITION KEY. Chaves primarias
--     NAO podem ser alteradas com UPDATE. E preciso DELETAR a linha da
--     particao antiga e INSERIR na particao nova.
-- Para isso e preciso conhecer o valor antigo do status (e o exportador
-- e o destino do embarque, que sao as chaves das outras tabelas).

-- Embarque 1: "Em trânsito" -> "Entregue"
-- (Exportadora Sul | Santos -> Roterdã | 40ft)
BEGIN BATCH
  UPDATE logistica.embarques_por_id
    SET status = 'Entregue'
    WHERE id_embarque = a0000000-0000-0000-0000-000000000001;

  UPDATE logistica.embarques_por_destino
    SET status = 'Entregue'
    WHERE porto_destino = 'Roterdã'
      AND id_embarque = a0000000-0000-0000-0000-000000000001;

  UPDATE logistica.embarques_por_exportador
    SET status = 'Entregue'
    WHERE exportador = 'Exportadora Sul'
      AND id_embarque = a0000000-0000-0000-0000-000000000001;

  DELETE FROM logistica.embarques_por_status
    WHERE status = 'Em trânsito'
      AND id_embarque = a0000000-0000-0000-0000-000000000001;

  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Entregue', a0000000-0000-0000-0000-000000000001, 'Exportadora Sul', 'Santos', 'Roterdã', '40ft');
APPLY BATCH;

-- Embarque 2: "Aguardando embarque" -> "Em trânsito"
-- (Exportadora Sul | Paranaguá -> Hamburgo | 20ft)
BEGIN BATCH
  UPDATE logistica.embarques_por_id
    SET status = 'Em trânsito'
    WHERE id_embarque = a0000000-0000-0000-0000-000000000002;

  UPDATE logistica.embarques_por_destino
    SET status = 'Em trânsito'
    WHERE porto_destino = 'Hamburgo'
      AND id_embarque = a0000000-0000-0000-0000-000000000002;

  UPDATE logistica.embarques_por_exportador
    SET status = 'Em trânsito'
    WHERE exportador = 'Exportadora Sul'
      AND id_embarque = a0000000-0000-0000-0000-000000000002;

  DELETE FROM logistica.embarques_por_status
    WHERE status = 'Aguardando embarque'
      AND id_embarque = a0000000-0000-0000-0000-000000000002;

  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Em trânsito', a0000000-0000-0000-0000-000000000002, 'Exportadora Sul', 'Paranaguá', 'Hamburgo', '20ft');
APPLY BATCH;

-- Verificacao: o embarque 1 saiu de "Em trânsito" e foi para "Entregue"
SELECT * FROM logistica.embarques_por_status WHERE status = 'Em trânsito';
SELECT * FROM logistica.embarques_por_status WHERE status = 'Entregue';

-- CONTRASTE (demonstracao): tentar alterar uma Partition Key com UPDATE.
-- Descomente para mostrar o erro (InvalidRequest: PRIMARY KEY part
-- porto_destino found in SET part).

-- UPDATE logistica.embarques_por_destino
--   SET porto_destino = 'Hamburgo'
--   WHERE porto_destino = 'Roterdã'
--     AND id_embarque = a0000000-0000-0000-0000-000000000003;
