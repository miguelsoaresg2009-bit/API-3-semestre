-- Script SQL para o banco de dados do ZenyAtlas
-- Baseado na análise do código React

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS zenyatlas;
USE zenyatlas;

-- Tabela de usuários (inclui administradores, funcionários e clientes)
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo ENUM('adm', 'funcionario', 'cliente') NOT NULL,
    nascimento DATE,
    cpf VARCHAR(14),
    cep VARCHAR(9),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de destinos
CREATE TABLE destinos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    imagem VARCHAR(500),
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    aereo VARCHAR(255),
    saida DATE,
    ativo BOOLEAN DEFAULT TRUE
);

-- Tabela de carrinho/pedidos (opcional, para persistir compras)
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    destino_id INT,
    metodo_pagamento VARCHAR(50),
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pendente', 'pago', 'cancelado') DEFAULT 'pendente',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (destino_id) REFERENCES destinos(id)
);

-- Inserir usuários padrão
INSERT INTO usuarios (nome, email, senha, tipo) VALUES
('Administrador', 'adm@zenyatlas.com', 'adm123', 'adm'),
('Funcionário', 'func@zenyatlas.com', 'func123', 'funcionario');

-- Inserir destinos
INSERT INTO destinos (nome, imagem, descricao, preco, aereo, saida) VALUES
('Praia do Forte', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80', 'Areias brancas, águas cristalinas e uma vibe relaxante.', 350.00, 'Aéreo ida e volta', '2025-02-16'),
('Machu Picchu', 'https://th.bing.com/th/id/OIP.ZtMc5PVmpXCVrn7i7-5paQHaE8?w=241&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3', 'Um dos destinos mais incríveis do mundo, repleto de história.', 1200.00, 'Aéreo ida e volta', '2025-02-23'),
('Paris', 'https://tse2.mm.bing.net/th/id/OIP.Sw13f8OS0jUvNjCTN3ZJngHaEo?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3', 'A cidade da luz e do romance, com a Torre Eiffel te esperando.', 3500.00, 'Aéreo ida e volta', '2025-03-01'),
('Grécia', 'https://www.infoescola.com/wp-content/uploads/2018/09/atenas-719305414.jpg', 'Ruínas antigas e águas cristalinas — um cenário inesquecível.', 8600.00, 'Aéreo ida e volta', '2025-03-15'),
('Singapura', 'https://www.qantas.com/content/dam/travelinsider/images/travel-tips/here-s-what-not-to-do-in-singapore/iStock-590050726.jpg', 'Cidade futurista e vibrante, com jardins suspensos e cultura única.', 6800.00, 'Aéreo ida e volta', '2025-03-08'),
('Ibiza', 'https://tse1.mm.bing.net/th/id/OIP.zX_XLiUfl9AmM6Sx5NP3kgAAAA?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3', 'Praias paradisíacas e vida noturna eletrizante.', 9000.00, 'Aéreo ida e volta', '2025-03-20'),
('Veneza', 'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?auto=format&fit=crop&w=800&q=80', 'Canais românticos e uma arquitetura inesquecível.', 7200.00, 'Aéreo ida e volta', '2025-03-12'),
('Dubai', 'https://i.pinimg.com/originals/81/fb/19/81fb1935ab2d5a4e5ad2a8c3156201c9.jpg', 'Luxo, inovação e desertos dourados — tudo em um só lugar.', 12000.00, 'Aéreo ida e volta', '2025-03-25'),
('Tóquio', 'https://images.unsplash.com/photo-1549693578-d683be217e58?auto=format&fit=crop&w=800&q=80', 'Tradição e tecnologia convivendo em harmonia.', 9500.00, 'Aéreo ida e volta', '2025-03-18'),
('Nova York', 'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?auto=format&fit=crop&w=800&q=80', 'A cidade que nunca dorme, cheia de cultura e vida urbana.', 6700.00, 'Aéreo ida e volta', '2025-03-10'),
('Cancún', 'https://tse3.mm.bing.net/th/id/OIP.ymd1IkUXn36EIXKgbolYigHaEK?rs=1&pid=ImgDetMain&o=7&rm=3', 'Sol, mar azul-turquesa e diversão garantida.', 5800.00, 'Aéreo ida e volta', '2025-03-05'),
('Fernando de Noronha', 'https://cdn.getyourguide.com/image/format=auto,fit=crop,gravity=auto,quality=60,width=270,height=180,dpr=1/tour_img/d9e93fed7e948de6919efcb3e1cda178e9aa424f3446a54c26ba99fc3be1c549.jpg', 'O paraíso brasileiro com águas cristalinas e natureza exuberante.', 4200.00, 'Aéreo ida e volta', '2025-02-28'),
('Roma', 'https://turismo.eurodicas.com.br/wp-content/uploads/2019/10/roma.jpg', 'História viva e gastronomia irresistível.', 8000.00, 'Aéreo ida e volta', '2025-03-22'),
('Londres', 'https://www.janeisatomas.com.br/wp-content/uploads/2016/08/londres.jpg', 'Tradição britânica e cultura moderna.', 7400.00, 'Aéreo ida e volta', '2025-03-14'),
('Berlim', 'https://www.cvc.com.br/dicas-de-viagem/wp-content/uploads/2021/06/Berlim.jpg', 'História e inovação em uma só cidade.', 6100.00, 'Aéreo ida e volta', '2025-03-07'),
('Buenos Aires', 'https://tse2.mm.bing.net/th/id/OIP.sQrtcYflobgOearytjPY4AHaE7?rs=1&pid=ImgDetMain&o=7&rm=3', 'Charme latino, tango e boa gastronomia.', 4500.00, 'Aéreo ida e volta', '2025-02-26');