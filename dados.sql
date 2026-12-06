-- Dados FICTÍCIOS, só para testar as consultas.

INSERT INTO produtos (nome, categoria) VALUES
    ('Notebook', 'Informática'),
    ('Mouse',    'Informática'),
    ('Teclado',  'Informática'),
    ('Monitor',  'Informática'),
    ('Cadeira',  'Escritório'),
    ('Mesa',     'Escritório');

INSERT INTO vendas (pedido_id, data_venda, cliente, produto, valor) VALUES
    (1,  '2026-01-08', 'Ana',    'Notebook', 3500.00),
    (1,  '2026-01-08', 'Ana',    'Mouse',      80.00),
    (2,  '2026-01-15', 'Bruno',  'Cadeira',   900.00),
    (3,  '2026-01-22', 'Carla',  'Teclado',   150.00),
    (4,  '2026-02-03', 'Ana',    'Monitor',  1200.00),
    (5,  '2026-02-10', 'Diego',  'Notebook', 3500.00),
    (5,  '2026-02-10', 'Diego',  'Mouse',      80.00),
    (5,  '2026-02-10', 'Diego',  'Teclado',   150.00),
    (6,  '2026-02-18', 'Bruno',  'Mesa',      700.00),
    (7,  '2026-03-05', 'Carla',  'Cadeira',   900.00),
    (8,  '2026-03-12', 'Elisa',  'Mouse',      80.00),
    (9,  '2026-03-20', 'Ana',    'Teclado',   150.00),
    (10, '2026-04-02', 'Diego',  'Monitor',  1200.00),
    (11, '2026-04-09', 'Elisa',  'Notebook', 3500.00),
    (11, '2026-04-09', 'Elisa',  'Monitor',  1200.00),
    (12, '2026-04-25', 'Bruno',  'Mouse',      80.00),
    (13, '2026-05-06', 'Carla',  'Mesa',      700.00),
    (13, '2026-05-06', 'Carla',  'Cadeira',   900.00),
    (14, '2026-05-19', 'Ana',    'Mouse',      80.00),
    (15, '2026-06-03', 'Elisa',  'Teclado',   150.00);
