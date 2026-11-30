# Cassandra: sistema de gerenciamento de embarques internacionais

Parte prática do trabalho **"Cassandra: uma análise arquitetural e prática do banco de dados NoSQL colunar"**.
Os scripts CQL criam, populam e manipulam um banco de embarques usando **Query-Driven Modeling** no Apache Cassandra (executado no Astra DB).

## Cenário

O sistema armazena embarques com: `id_embarque`, `exportador`, `porto_origem`, `porto_destino`, `tipo_conteiner` e `status`.

As consultas que ele precisa responder (definidas **antes** das tabelas):

| Consulta | Pergunta |
|---|---|
| Q1 | Qual é o embarque com este identificador? |
| Q2 | Quais embarques vão para este porto de destino? |
| Q3 | Quais são os embarques deste exportador? |
| Q4 | Quais embarques têm este status? |

## Modelo

Banco `projeto_cassandra` > Keyspace `logistica` > 4 tabelas com as mesmas colunas (dados duplicados de propósito, a desnormalização), cada uma com uma Partition Key diferente:

| Tabela | Partition Key | Clustering Key | Consulta |
|---|---|---|---|
| `embarques_por_id` | `id_embarque` | (nenhuma) | Q1 |
| `embarques_por_destino` | `porto_destino` | `id_embarque` | Q2 |
| `embarques_por_exportador` | `exportador` | `id_embarque` | Q3 |
| `embarques_por_status` | `status` | `id_embarque` | Q4 |

**Por que assim:** o Cassandra espalha as partições entre os nós, e um JOIN entre máquinas seria lento. Com uma tabela por consulta, cada leitura acessa uma única partição.

## Arquivos (executar nesta ordem)

| # | Arquivo | O que faz |
|---|---|---|
| 1 | `criar_keyspace.cql` | Cria o Keyspace `logistica` (no Astra, ele já é criado pelo dashboard) |
| 2 | `criar_tabelas.cql` | Cria as 4 tabelas |
| 3 | `inserir_dados.cql` | Insere 6 embarques, cada um nas 4 tabelas via `BATCH` |
| 4 | `consultas.cql` | Executa Q1 a Q4 e mostra uma consulta recusada (comentada) |
| 5 | `atualizacoes.cql` | Altera o status de embarques nas 4 tabelas |
| 6 | `exclusoes.cql` | Remove um embarque das 4 tabelas |

Depois do passo 5, rode de novo as consultas Q1 a Q4 para ver as mudanças.

## Como executar no Astra DB

1. Crie o banco `projeto_cassandra` com o Keyspace `logistica` pelo dashboard.
2. Abra o **CQL Console** do banco.
3. Pule o arquivo 1 e copie o conteúdo dos demais, um por vez, na ordem acima.
   Se o console reclamar de vários comandos de uma vez, cole um comando por vez.

Em um Cassandra local (Docker): `docker run -d --name cassandra -p 9042:9042 cassandra`, depois `docker exec -it cassandra cqlsh` e `SOURCE '/caminho/arquivo.cql';` para cada arquivo (copie os arquivos para o contêiner antes).

## Pontos a observar

- **O mesmo `id_embarque` nas 4 tabelas.** Por isso os UUIDs dos dados de exemplo são fixos, e não gerados com `uuid()` em cada `INSERT`.
- **`BATCH` mantém as cópias sincronizadas.** Se um `INSERT` falhar, o Cassandra reaplica o lote. Ele serve para manter tabelas desnormalizadas coerentes, e não para ganhar desempenho.
- **Partition Key não se altera com `UPDATE`.** Em `embarques_por_status`, mudar o status exige `DELETE` na partição antiga e `INSERT` na nova (veja `atualizacoes.cql`).
- **Exclusão exige a chave primária completa**, então é preciso conhecer o exportador, o destino e o status do embarque.
- **Filtrar por coluna que não é Partition Key é recusado.** `ALLOW FILTERING` força a consulta, mas varre várias partições, o que o modelo busca evitar.
- **Limitação do modelo:** `status` tem poucos valores distintos, então todos os embarques "Em trânsito" ficam na mesma partição. Com milhões de embarques isso vira uma partição gigante (*hot partition*). Em um sistema real, seria preciso adicionar outra coluna à Partition Key (por exemplo, a data), mas isso foge ao escopo do trabalho.
