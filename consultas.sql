-- Selecione um bloco de cada vez e execute somente o trecho selecionado.
-- Ao reabrir o banco, rode este primeiro bloco antes de editar.
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;

-- 1. O mesmo modelo pode ter carros em situações diferentes.
SELECT * FROM frota WHERE modelo = 'Onix';

-- 2. Quais carros posso alugar?
SELECT * FROM frota WHERE situacao = 'Disponível' ORDER BY modelo;

-- 3. Quem está com cada carro?
SELECT l.id_locacao, c.nome, m.modelo, v.placa, l.data_locacao, l.data_prevista
FROM locacoes l
JOIN clientes c ON c.id_cliente = l.id_cliente
JOIN veiculos v ON v.id_veiculo = l.id_veiculo
JOIN modelos m ON m.id_modelo = v.id_modelo
WHERE l.data_devolucao IS NULL;

-- 4. Quanto custou cada locação encerrada?
-- Cobramos a diferença entre as datas, com mínimo de uma diária.
SELECT l.id_locacao, c.nome, v.placa,
       MAX(1, CAST(julianday(l.data_devolucao) - julianday(l.data_locacao) AS INTEGER)) AS dias,
       l.valor_diaria / 100.0 AS diaria_reais,
       MAX(1, CAST(julianday(l.data_devolucao) - julianday(l.data_locacao) AS INTEGER))
           * l.valor_diaria / 100.0 AS total_reais
FROM locacoes l
JOIN clientes c ON c.id_cliente = l.id_cliente
JOIN veiculos v ON v.id_veiculo = l.id_veiculo
WHERE l.data_devolucao IS NOT NULL;

-- 5. Teste opcional. Selecione apenas o conteúdo entre os delimitadores do comentário abaixo.
-- O teste registra uma retirada e uma devolução e depois desfaz as duas.
-- Observe os resultados dos SELECTs. O carro 31 volta a ficar disponível.
/*
SAVEPOINT demonstracao;
INSERT INTO locacoes (id_cliente, id_veiculo, data_locacao, data_prevista, valor_diaria)
SELECT 1, v.id_veiculo, '2026-12-23', '2026-12-25', m.valor_diaria
FROM veiculos v JOIN modelos m ON v.id_modelo = m.id_modelo
WHERE v.id_veiculo = 31;
SELECT * FROM frota WHERE id_veiculo = 31;
UPDATE locacoes SET data_devolucao = '2026-12-25'
WHERE id_locacao = last_insert_rowid() AND id_veiculo = 31 AND data_devolucao IS NULL;
SELECT * FROM frota WHERE id_veiculo = 31;
ROLLBACK TO demonstracao;
RELEASE demonstracao;
*/
