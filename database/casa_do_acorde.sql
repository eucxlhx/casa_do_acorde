-- ============================================================
-- Casa do Acorde - loja de instrumentos musicais
-- Script do banco de dados (MySQL / MariaDB)
-- Rodar no phpMyAdmin (aba SQL) ou pelo terminal:
--   mysql -u root < casa_do_acorde.sql
-- ============================================================

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS casa_do_acorde;
CREATE DATABASE casa_do_acorde
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE casa_do_acorde;

-- ----------------------------
-- usuarios (quem acessa o painel admin)
-- ----------------------------
CREATE TABLE usuarios (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE,
    senha      VARCHAR(255) NOT NULL,
    nivel      ENUM('admin','funcionario') NOT NULL DEFAULT 'funcionario',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------
-- clientes (se cadastram pela loja)
-- ----------------------------
CREATE TABLE clientes (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE,
    telefone   VARCHAR(20)  NOT NULL,
    cidade     VARCHAR(80),
    senha      VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------
-- categorias
-- ----------------------------
CREATE TABLE categorias (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(60) NOT NULL UNIQUE,
    descricao VARCHAR(255)
) ENGINE=InnoDB;

-- ----------------------------
-- fornecedores
-- ----------------------------
CREATE TABLE fornecedores (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nome     VARCHAR(100) NOT NULL,
    cnpj     VARCHAR(18)  NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email    VARCHAR(150),
    cidade   VARCHAR(80)
) ENGINE=InnoDB;

-- ----------------------------
-- produtos
-- ----------------------------
CREATE TABLE produtos (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id  INT NOT NULL,
    fornecedor_id INT NULL,
    nome          VARCHAR(120) NOT NULL,
    marca         VARCHAR(60),
    descricao     TEXT,
    preco         DECIMAL(10,2) NOT NULL,
    estoque       INT NOT NULL DEFAULT 0,
    imagem        VARCHAR(255),
    destaque      TINYINT(1) NOT NULL DEFAULT 0,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_produto_categoria  FOREIGN KEY (categoria_id)  REFERENCES categorias(id),
    CONSTRAINT fk_produto_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES fornecedores(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- ----------------------------
-- pedidos
-- ----------------------------
CREATE TABLE pedidos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id  INT NOT NULL,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      ENUM('pendente','pago','enviado','entregue','cancelado') NOT NULL DEFAULT 'pendente',
    total       DECIMAL(10,2) NOT NULL DEFAULT 0,
    observacao  VARCHAR(255),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id)
) ENGINE=InnoDB;

-- ----------------------------
-- itens_pedido (ligação N:N entre pedidos e produtos)
-- ----------------------------
CREATE TABLE itens_pedido (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id      INT NOT NULL,
    produto_id     INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_item_pedido  FOREIGN KEY (pedido_id)  REFERENCES pedidos(id) ON DELETE CASCADE,
    CONSTRAINT fk_item_produto FOREIGN KEY (produto_id) REFERENCES produtos(id)
) ENGINE=InnoDB;


-- ============================================================
-- DADOS INICIAIS PARA TESTE
-- ============================================================

-- senhas: admin123 (admin) e func123 (funcionario)
INSERT INTO usuarios (nome, email, senha, nivel) VALUES
('Administrador', 'admin@casadoacorde.com', '$2y$10$xBJ2aztcAaMmXI2TSSi0K.UA.CYQa2UKGKKgFXubZHkKwMa0GF6KW', 'admin'),
('Carlos Vendas', 'carlos@casadoacorde.com', '$2y$10$H1ll9c.iwxzfrE1/3vVZD.GXtOkMMU0bU93evn4gWk1SQuqnYCoai', 'funcionario');

-- senha de todos os clientes de teste: 123456
INSERT INTO clientes (nome, email, telefone, cidade, senha) VALUES
('Juliana Martins Costa', 'juliana@email.com', '(31) 98877-1234', 'Belo Horizonte', '$2y$10$NfftazHcZlCHoOYx76Sl5.lJ49K.H0PlbzCp25GfzzI5XMPf4UcB2'),
('Pedro Henrique Lima',  'pedro@email.com',   '(31) 99654-0098', 'Contagem',       '$2y$10$NfftazHcZlCHoOYx76Sl5.lJ49K.H0PlbzCp25GfzzI5XMPf4UcB2'),
('Ana Clara Rocha',      'anaclara@email.com','(11) 97412-5566', 'São Paulo',      '$2y$10$NfftazHcZlCHoOYx76Sl5.lJ49K.H0PlbzCp25GfzzI5XMPf4UcB2');

INSERT INTO categorias (nome, descricao) VALUES
('Violões',        'Violões acústicos, eletroacústicos e de nylon'),
('Guitarras',      'Guitarras elétricas de vários modelos'),
('Contrabaixos',   'Baixos de 4 e 5 cordas'),
('Teclados',       'Teclados e pianos digitais'),
('Baterias',       'Baterias acústicas, eletrônicas e peças avulsas'),
('Acessórios',     'Cordas, palhetas, cabos, capas e afinadores');

INSERT INTO fornecedores (nome, cnpj, telefone, email, cidade) VALUES
('Som Brasil Distribuidora', '12.345.678/0001-90', '(11) 3344-5566', 'vendas@sombrasil.com.br', 'São Paulo'),
('Minas Musical Atacado',    '98.765.432/0001-10', '(31) 3222-1100', 'contato@minasmusical.com.br', 'Belo Horizonte'),
('Ritmo Sul Importados',     '45.678.912/0001-33', '(51) 3011-7788', 'comercial@ritmosul.com.br', 'Porto Alegre');

INSERT INTO produtos (categoria_id, fornecedor_id, nome, marca, descricao, preco, estoque, destaque) VALUES
(1, 1, 'Violão Folk Eletroacústico FX310', 'Yamaha', 'Violão folk com tampo em spruce, captador e afinador embutido. Bom para quem está começando e para tocar em pequenos shows.', 1299.90, 8, 1),
(1, 2, 'Violão Nylon Clássico C40', 'Yamaha', 'Violão de nylon clássico, leve e com som equilibrado. Muito usado em aulas.', 749.00, 12, 0),
(1, 2, 'Violão Aço Estudante GS-1', 'Giannini', 'Violão de aço para iniciantes, braço fino e confortavel.', 459.90, 3, 0),
(2, 1, 'Guitarra Stratocaster Standard', 'Tagima', 'Guitarra modelo strato com 3 captadores single coil e ponte tremolo.', 1890.00, 5, 1),
(2, 3, 'Guitarra Les Paul Special II', 'Epiphone', 'Corpo sólido, dois humbuckers e timbre mais encorpado. Otima para rock.', 2650.00, 2, 1),
(3, 1, 'Contrabaixo Jazz Bass 4 cordas', 'Tagima', 'Baixo 4 cordas modelo jazz bass com dois captadores single.', 1750.00, 4, 0),
(3, 3, 'Contrabaixo Ativo 5 cordas', 'Cort', 'Baixo de 5 cordas com eletrônica ativa e equalização de 3 bandas.', 2980.00, 0, 0),
(4, 2, 'Teclado Arranjador PSR-E373', 'Yamaha', 'Teclado com 61 teclas sensitivas, 622 timbres e função de aprendizado.', 1599.00, 6, 1),
(4, 1, 'Piano Digital P-45', 'Yamaha', 'Piano digital com 88 teclas pesadas, ideal para estudo em casa.', 3899.00, 2, 0),
(5, 3, 'Bateria Acústica Completa 5 peças', 'Michael', 'Kit completo com bumbo 22, caixa, tons, surdo, pratos e banco.', 2799.00, 1, 0),
(5, 3, 'Baqueta 5A Madeira (par)', 'Liverpool', 'Par de baquetas 5A em madeira marfim.', 39.90, 40, 0),
(6, 2, 'Encordoamento Aço 0.10', 'Elixir', 'Jogo de cordas de aço com revestimento, dura mais que cordas comuns.', 89.90, 30, 0),
(6, 2, 'Afinador Clip Digital', 'Cherub', 'Afinador de clip para violão, guitarra, baixo e ukulele.', 59.90, 25, 0),
(6, 1, 'Cabo P10 3 metros', 'Santo Angelo', 'Cabo para instrumento com plugs P10 reforçados.', 69.90, 18, 0),
(6, 1, 'Capa Acolchoada para Violão', 'Avs', 'Capa com espuma de 10mm, alca de mochila e bolso frontal.', 119.00, 10, 0);

-- alguns pedidos ja feitos para o dashboard nao ficar vazio
INSERT INTO pedidos (cliente_id, data_pedido, status, total, observacao) VALUES
(1, '2026-04-11 14:20:00', 'entregue', 1389.80, NULL),
(2, '2026-05-10 09:45:00', 'enviado',  1890.00, 'Entregar no período da tarde'),
(3, '2026-05-18 19:10:00', 'pago',      169.70, NULL),
(1, '2026-06-01 16:30:00', 'pendente', 1599.00, NULL);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(1, 1,  1, 1299.90),
(1, 12, 1,   89.90),
(2, 4,  1, 1890.00),
(3, 13, 1,   59.90),
(3, 14, 1,   69.90),
(3, 11, 1,   39.90),
(4, 8,  1, 1599.00);

-- Fotos cadastradas no painel da loja
UPDATE produtos SET imagem = 'prod_6b08f6ea7b4bf.jpeg' WHERE id = 1;
UPDATE produtos SET imagem = 'prod_6b08f6c5b796d.jpeg' WHERE id = 2;
UPDATE produtos SET imagem = 'prod_6b08f7028b855.jpeg' WHERE id = 3;
UPDATE produtos SET imagem = 'prod_6b08f75f80789.jpeg' WHERE id = 4;
UPDATE produtos SET imagem = 'prod_6b08f778be155.jpeg' WHERE id = 5;
UPDATE produtos SET imagem = 'prod_6b08f6963c823.jpeg' WHERE id = 6;
UPDATE produtos SET imagem = 'prod_6b08f672dfa03.jpeg' WHERE id = 7;
UPDATE produtos SET imagem = 'prod_6b08f71f2a6bf.jpeg' WHERE id = 8;
UPDATE produtos SET imagem = 'prod_6b08f73a36ecf.jpeg' WHERE id = 9;
UPDATE produtos SET imagem = 'prod_6b08f61da6c86.jpeg' WHERE id = 10;
UPDATE produtos SET imagem = 'prod_6b08f605c0ea5.jpeg' WHERE id = 11;
UPDATE produtos SET imagem = 'prod_6b08f6b07e87b.jpeg' WHERE id = 12;
UPDATE produtos SET imagem = 'prod_6b08f5e12a81f.jpeg' WHERE id = 13;
UPDATE produtos SET imagem = 'prod_6b08f634a9b29.jpeg' WHERE id = 14;
UPDATE produtos SET imagem = 'prod_6b08f6515c4b8.jpeg' WHERE id = 15;
