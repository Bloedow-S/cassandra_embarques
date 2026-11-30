-- inserir_dados.cql
-- Insere 6 embarques.

-- Como o modelo e desnormalizado, CADA embarque e gravado nas QUATRO
-- tabelas. O BATCH agrupa as quatro gravacoes para que as copias
-- fiquem consistentes entre si (se uma falhar, o Cassandra reaplica o
-- lote). O MESMO id_embarque e repetido nas quatro tabelas: por isso os
-- UUIDs sao fixos aqui, e nao gerados com uuid() em cada INSERT.

-- Embarque 1: Exportadora Sul | Santos -> Roterdã | 40ft | Em trânsito
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000001, 'Exportadora Sul', 'Santos', 'Roterdã', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Roterdã', a0000000-0000-0000-0000-000000000001, 'Exportadora Sul', 'Santos', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Exportadora Sul', a0000000-0000-0000-0000-000000000001, 'Santos', 'Roterdã', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Em trânsito', a0000000-0000-0000-0000-000000000001, 'Exportadora Sul', 'Santos', 'Roterdã', '40ft');
APPLY BATCH;

-- Embarque 2: Exportadora Sul | Paranaguá -> Hamburgo | 20ft | Aguardando embarque
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000002, 'Exportadora Sul', 'Paranaguá', 'Hamburgo', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Hamburgo', a0000000-0000-0000-0000-000000000002, 'Exportadora Sul', 'Paranaguá', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Exportadora Sul', a0000000-0000-0000-0000-000000000002, 'Paranaguá', 'Hamburgo', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Aguardando embarque', a0000000-0000-0000-0000-000000000002, 'Exportadora Sul', 'Paranaguá', 'Hamburgo', '20ft');
APPLY BATCH;

-- Embarque 3: Agro Brasil | Santos -> Roterdã | 40ft refrigerado | Em trânsito
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000003, 'Agro Brasil', 'Santos', 'Roterdã', '40ft refrigerado', 'Em trânsito');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Roterdã', a0000000-0000-0000-0000-000000000003, 'Agro Brasil', 'Santos', '40ft refrigerado', 'Em trânsito');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Agro Brasil', a0000000-0000-0000-0000-000000000003, 'Santos', 'Roterdã', '40ft refrigerado', 'Em trânsito');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Em trânsito', a0000000-0000-0000-0000-000000000003, 'Agro Brasil', 'Santos', 'Roterdã', '40ft refrigerado');
APPLY BATCH;

-- Embarque 4: Agro Brasil | Rio Grande -> Xangai | 40ft | Entregue
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000004, 'Agro Brasil', 'Rio Grande', 'Xangai', '40ft', 'Entregue');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Xangai', a0000000-0000-0000-0000-000000000004, 'Agro Brasil', 'Rio Grande', '40ft', 'Entregue');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Agro Brasil', a0000000-0000-0000-0000-000000000004, 'Rio Grande', 'Xangai', '40ft', 'Entregue');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Entregue', a0000000-0000-0000-0000-000000000004, 'Agro Brasil', 'Rio Grande', 'Xangai', '40ft');
APPLY BATCH;

-- Embarque 5: Metalúrgica Gaúcha | Rio Grande -> Hamburgo | 20ft | Aguardando embarque
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000005, 'Metalúrgica Gaúcha', 'Rio Grande', 'Hamburgo', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Hamburgo', a0000000-0000-0000-0000-000000000005, 'Metalúrgica Gaúcha', 'Rio Grande', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Metalúrgica Gaúcha', a0000000-0000-0000-0000-000000000005, 'Rio Grande', 'Hamburgo', '20ft', 'Aguardando embarque');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Aguardando embarque', a0000000-0000-0000-0000-000000000005, 'Metalúrgica Gaúcha', 'Rio Grande', 'Hamburgo', '20ft');
APPLY BATCH;

-- Embarque 6: Têxtil Norte | Itajaí -> Los Angeles | 40ft | Em trânsito
BEGIN BATCH
  INSERT INTO logistica.embarques_por_id (id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES (a0000000-0000-0000-0000-000000000006, 'Têxtil Norte', 'Itajaí', 'Los Angeles', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_destino (porto_destino, id_embarque, exportador, porto_origem, tipo_conteiner, status)
    VALUES ('Los Angeles', a0000000-0000-0000-0000-000000000006, 'Têxtil Norte', 'Itajaí', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_exportador (exportador, id_embarque, porto_origem, porto_destino, tipo_conteiner, status)
    VALUES ('Têxtil Norte', a0000000-0000-0000-0000-000000000006, 'Itajaí', 'Los Angeles', '40ft', 'Em trânsito');
  INSERT INTO logistica.embarques_por_status (status, id_embarque, exportador, porto_origem, porto_destino, tipo_conteiner)
    VALUES ('Em trânsito', a0000000-0000-0000-0000-000000000006, 'Têxtil Norte', 'Itajaí', 'Los Angeles', '40ft');
APPLY BATCH;
