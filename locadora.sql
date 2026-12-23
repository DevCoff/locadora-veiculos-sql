-- Locadora | SQLite
-- Abra locadora.db vazio ou com a tabela clientes da primeira etapa.
-- Grave edições pendentes antes de executar. Ative as chaves a cada conexão.
PRAGMA foreign_keys = ON;

-- 1. Cadastros
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    cpf TEXT NOT NULL UNIQUE,
    telefone TEXT NOT NULL,
    cnh TEXT NOT NULL UNIQUE
);

-- R$ 120,00 são 12000 centavos.
CREATE TABLE IF NOT EXISTS modelos (
    id_modelo INTEGER PRIMARY KEY,
    marca TEXT NOT NULL,
    modelo TEXT NOT NULL,
    valor_diaria INTEGER NOT NULL CHECK (valor_diaria > 0),
    UNIQUE (marca, modelo)
);

CREATE TABLE IF NOT EXISTS veiculos (
    id_veiculo INTEGER PRIMARY KEY,
    id_modelo INTEGER NOT NULL REFERENCES modelos(id_modelo),
    placa TEXT NOT NULL UNIQUE COLLATE NOCASE,
    ano INTEGER NOT NULL,
    cor TEXT NOT NULL
);

-- 2. Uma locação pertence a um cliente e a um veículo.
-- A diária fica registrada pelo preço combinado na retirada.
CREATE TABLE IF NOT EXISTS locacoes (
    id_locacao INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id_cliente),
    id_veiculo INTEGER NOT NULL REFERENCES veiculos(id_veiculo),
    data_locacao TEXT NOT NULL,
    data_prevista TEXT NOT NULL,
    data_devolucao TEXT,
    valor_diaria INTEGER NOT NULL CHECK (valor_diaria > 0),
    CHECK (data_locacao IS date(data_locacao, '+0 days')),
    CHECK (data_prevista IS date(data_prevista, '+0 days')),
    CHECK (data_devolucao IS date(data_devolucao, '+0 days')),
    CHECK (data_prevista >= data_locacao),
    CHECK (data_devolucao IS NULL OR data_devolucao >= data_locacao)
);

-- Sem devolução, o carro continua alugado. Só pode haver uma
-- locação aberta por veículo, mesmo que os clientes sejam diferentes.
CREATE UNIQUE INDEX IF NOT EXISTS uma_locacao_aberta
ON locacoes (id_veiculo)
WHERE data_devolucao IS NULL;

-- 3. Dados fictícios para a apresentação.
-- ON CONFLICT evita repetir os códigos de exemplo ao executar de novo.
INSERT INTO clientes (id_cliente, nome, cpf, telefone, cnh) VALUES
    (1, 'Ana Silva', '00000000001', '51000000001', '00000000011'),
    (2, 'Bruno Costa', '00000000002', '51000000002', '00000000012'),
    (3, 'Carla Lima', '00000000003', '51000000003', '00000000013')
ON CONFLICT(id_cliente) DO NOTHING;

INSERT INTO modelos (id_modelo, marca, modelo, valor_diaria) VALUES
    (1, 'Chevrolet', 'Onix', 12000),
    (2, 'Volkswagen', 'Polo', 13000),
    (3, 'Fiat', 'Argo', 11000),
    (4, 'Toyota', 'Corolla', 20000),
    (5, 'Hyundai', 'HB20', 12500),
    (6, 'Renault', 'Kwid', 9500),
    (7, 'Fiat', 'Mobi', 9500),
    (8, 'Honda', 'City', 16000),
    (9, 'Nissan', 'Versa', 15000),
    (10, 'Jeep', 'Renegade', 18000),
    (11, 'Fiat', 'Cronos', 13500),
    (12, 'Chevrolet', 'Tracker', 17500),
    (13, 'Volkswagen', 'T-Cross', 18500),
    (14, 'Toyota', 'Yaris', 14500),
    (15, 'Honda', 'Civic', 21000),
    (16, 'Nissan', 'Kicks', 17000),
    (17, 'Renault', 'Duster', 16500),
    (18, 'Hyundai', 'Creta', 18000),
    (19, 'Jeep', 'Compass', 23000),
    (20, 'Fiat', 'Strada', 15500),
    (21, 'Fiat', 'Toro', 22000),
    (22, 'Chevrolet', 'Spin', 19000),
    (23, 'Volkswagen', 'Virtus', 15000),
    (24, 'Peugeot', '208', 12000),
    (25, 'Citroën', 'C3', 11500),
    (26, 'Ford', 'Ka', 10000),
    (27, 'Volkswagen', 'Gol', 10500),
    (28, 'Chevrolet', 'Prisma', 11000),
    (29, 'Renault', 'Logan', 11500),
    (30, 'Toyota', 'Hilux', 29000)
ON CONFLICT(id_modelo) DO NOTHING;

-- Há dois Onix, cada um com sua placa.
INSERT INTO veiculos (id_veiculo, id_modelo, placa, ano, cor) VALUES
    (1, 1, 'ABC1A01', 2023, 'Branco'),
    (2, 2, 'ABC1A02', 2023, 'Preto'),
    (3, 3, 'ABC1A03', 2023, 'Prata'),
    (4, 4, 'ABC1A04', 2023, 'Azul'),
    (5, 5, 'ABC1A05', 2023, 'Cinza'),
    (6, 6, 'ABC1A06', 2023, 'Branco'),
    (7, 7, 'ABC1A07', 2023, 'Preto'),
    (8, 8, 'ABC1A08', 2023, 'Prata'),
    (9, 9, 'ABC1A09', 2023, 'Azul'),
    (10, 10, 'ABC1A10', 2023, 'Cinza'),
    (11, 11, 'ABC1A11', 2023, 'Branco'),
    (12, 12, 'ABC1A12', 2023, 'Preto'),
    (13, 13, 'ABC1A13', 2023, 'Prata'),
    (14, 14, 'ABC1A14', 2023, 'Azul'),
    (15, 15, 'ABC1A15', 2023, 'Cinza'),
    (16, 16, 'ABC1A16', 2023, 'Branco'),
    (17, 17, 'ABC1A17', 2023, 'Preto'),
    (18, 18, 'ABC1A18', 2023, 'Prata'),
    (19, 19, 'ABC1A19', 2023, 'Azul'),
    (20, 20, 'ABC1A20', 2023, 'Cinza'),
    (21, 21, 'ABC1A21', 2023, 'Branco'),
    (22, 22, 'ABC1A22', 2023, 'Preto'),
    (23, 23, 'ABC1A23', 2023, 'Prata'),
    (24, 24, 'ABC1A24', 2023, 'Azul'),
    (25, 25, 'ABC1A25', 2023, 'Cinza'),
    (26, 26, 'ABC1A26', 2019, 'Branco'),
    (27, 27, 'ABC1A27', 2019, 'Preto'),
    (28, 28, 'ABC1A28', 2019, 'Prata'),
    (29, 29, 'ABC1A29', 2023, 'Azul'),
    (30, 30, 'ABC1A30', 2023, 'Cinza'),
    (31, 1, 'ABC1A31', 2023, 'Preto')
ON CONFLICT(id_veiculo) DO NOTHING;

INSERT INTO locacoes (id_locacao, id_cliente, id_veiculo, data_locacao,
                      data_prevista, data_devolucao, valor_diaria) VALUES
    (1, 1, 1, '2026-12-10', '2026-12-13', '2026-12-13', 12000),
    (2, 2, 2, '2026-12-22', '2026-12-26', NULL, 13000),
    (3, 3, 1, '2026-12-23', '2026-12-27', NULL, 12000)
ON CONFLICT(id_locacao) DO NOTHING;

-- 4. A situação é calculada usando apenas as locações abertas.
CREATE VIEW IF NOT EXISTS frota AS
SELECT v.id_veiculo, m.marca, m.modelo, v.placa, v.cor,
       m.valor_diaria / 100.0 AS diaria_reais,
       CASE WHEN l.id_locacao IS NULL THEN 'Disponível'
            ELSE 'Alugado' END AS situacao
FROM veiculos v
JOIN modelos m ON m.id_modelo = v.id_modelo
LEFT JOIN locacoes l ON l.id_veiculo = v.id_veiculo
                    AND l.data_devolucao IS NULL;

-- 5. Resultado da instalação. Na primeira execução, espere 30, 31, 3, 3, 29 e 2.
SELECT (SELECT COUNT(*) FROM modelos) AS modelos,
       (SELECT COUNT(*) FROM veiculos) AS veiculos,
       (SELECT COUNT(*) FROM clientes) AS clientes,
       (SELECT COUNT(*) FROM locacoes) AS locacoes,
       (SELECT COUNT(*) FROM frota WHERE situacao = 'Disponível') AS disponiveis,
       (SELECT COUNT(*) FROM frota WHERE situacao = 'Alugado') AS alugados;
