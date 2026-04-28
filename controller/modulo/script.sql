
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- Tabelas base
-- ------------------------------------------------------------

CREATE TABLE tb_genero (
    id_genero INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE tb_nacionalidade (
    id_nacionalidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_tipo_redes_sociais (
    id_tipo_redes_sociais INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_status (
    id_status INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_genero_musical (
    id_genero_musical INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE tb_foto (
    id_foto INT AUTO_INCREMENT PRIMARY KEY,
    foto VARCHAR(255) NOT NULL
);

-- ------------------------------------------------------------
-- Endereço (COM LAT/LONG)
-- ------------------------------------------------------------

CREATE TABLE tb_endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    cep VARCHAR(10),
    cidade VARCHAR(100),
    estado VARCHAR(2),
    logradouro VARCHAR(255),
    numero VARCHAR(20),
    complemento TEXT,
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

-- ------------------------------------------------------------
-- Usuário
-- ------------------------------------------------------------

CREATE TABLE tb_usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    cpf VARCHAR(20),
    data_nasc DATE,
    nacionalidade_id INT,
    endereco_id INT,
    genero_id INT,
    criado DATETIME DEFAULT CURRENT_TIMESTAMP,
    ultima_atualizacao DATETIME,

    FOREIGN KEY (nacionalidade_id) REFERENCES tb_nacionalidade(id_nacionalidade),
    FOREIGN KEY (endereco_id) REFERENCES tb_endereco(id_endereco),
    FOREIGN KEY (genero_id) REFERENCES tb_genero(id_genero)
);

-- ------------------------------------------------------------
-- Usuário × Foto
-- ------------------------------------------------------------

CREATE TABLE tb_usuario_foto (
    foto_id INT,
    usuario_id INT,
    PRIMARY KEY (foto_id, usuario_id),

    FOREIGN KEY (foto_id) REFERENCES tb_foto(id_foto) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Redes sociais
-- ------------------------------------------------------------

CREATE TABLE tb_redes_sociais (
    id_redes_sociais INT AUTO_INCREMENT PRIMARY KEY,
    link VARCHAR(255) NOT NULL,
    tipo_id INT NOT NULL,
    usuario_id INT NOT NULL,

    FOREIGN KEY (tipo_id) REFERENCES tb_tipo_redes_sociais(id_tipo_redes_sociais),
    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Artista
-- ------------------------------------------------------------

CREATE TABLE tb_artista (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nome_artistico VARCHAR(150) NOT NULL,
    usuario_id INT UNIQUE,
    descricao TEXT,

    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Organizador
-- ------------------------------------------------------------

CREATE TABLE tb_organizador (
    id_organizador INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNIQUE,

    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Evento
-- ------------------------------------------------------------

CREATE TABLE tb_evento (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    local VARCHAR(255),
    data DATE NOT NULL,
    hora_inicio TIME,
    hora_fim TIME,
    endereco_id INT,

    FOREIGN KEY (endereco_id) REFERENCES tb_endereco(id_endereco)
);

-- ------------------------------------------------------------
-- Evento × Organizador
-- ------------------------------------------------------------

CREATE TABLE tb_evento_organizador (
    evento_id INT,
    organizador_id INT,
    criado DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (evento_id, organizador_id),

    FOREIGN KEY (evento_id) REFERENCES tb_evento(id_evento) ON DELETE CASCADE,
    FOREIGN KEY (organizador_id) REFERENCES tb_organizador(id_organizador) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Evento × Foto
-- ------------------------------------------------------------

CREATE TABLE tb_evento_foto (
    foto_id INT,
    evento_id INT,
    PRIMARY KEY (foto_id, evento_id),

    FOREIGN KEY (foto_id) REFERENCES tb_foto(id_foto) ON DELETE CASCADE,
    FOREIGN KEY (evento_id) REFERENCES tb_evento(id_evento) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Artista × Gênero
-- ------------------------------------------------------------

CREATE TABLE tb_artista_genero_musical (
    genero_musical_id INT,
    artista_id INT,
    PRIMARY KEY (genero_musical_id, artista_id),

    FOREIGN KEY (genero_musical_id) REFERENCES tb_genero_musical(id_genero_musical),
    FOREIGN KEY (artista_id) REFERENCES tb_artista(id_artista) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Evento × Artista
-- ------------------------------------------------------------

CREATE TABLE tb_evento_artista (
    id_evento_artista INT AUTO_INCREMENT PRIMARY KEY,
    artista_id INT NOT NULL,
    evento_id INT NOT NULL,

    cache_esperado DECIMAL(10,2),
    cache_ofertado DECIMAL(10,2),
    cache_final DECIMAL(10,2),
    contra_proposta DECIMAL(10,2),

    sobre_artista TEXT,
    motivo_inscricao TEXT,

    UNIQUE (artista_id, evento_id),

    FOREIGN KEY (artista_id) REFERENCES tb_artista(id_artista) ON DELETE CASCADE,
    FOREIGN KEY (evento_id) REFERENCES tb_evento(id_evento) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Histórico de status do artista no evento
-- ------------------------------------------------------------

CREATE TABLE tb_evento_artista_status (
    id_evento_artista_status INT AUTO_INCREMENT PRIMARY KEY,
    evento_artista_id INT NOT NULL,
    status_id INT NOT NULL,
    data_hora DATETIME NOT NULL,

    FOREIGN KEY (evento_artista_id) REFERENCES tb_evento_artista(id_evento_artista) ON DELETE CASCADE,
    FOREIGN KEY (status_id) REFERENCES tb_status(id_status)
);

-- ------------------------------------------------------------
-- Status do evento
-- ------------------------------------------------------------

CREATE TABLE tb_evento_status (
    id_evento_status INT AUTO_INCREMENT PRIMARY KEY,
    evento_id INT NOT NULL,
    status_id INT NOT NULL,
    data_hora DATETIME NOT NULL,

    FOREIGN KEY (evento_id) REFERENCES tb_evento(id_evento) ON DELETE CASCADE,
    FOREIGN KEY (status_id) REFERENCES tb_status(id_status)
);

-- ------------------------------------------------------------
-- Avaliação de evento
-- ------------------------------------------------------------

CREATE TABLE tb_avaliacao_evento (
    id_avaliacao_evento INT AUTO_INCREMENT PRIMARY KEY,
    numero_estrelas INT NOT NULL,
    usuario_id INT NOT NULL,
    evento_id INT NOT NULL,
    data_avaliacao DATETIME DEFAULT CURRENT_TIMESTAMP,


    UNIQUE (usuario_id, evento_id),

    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (evento_id) REFERENCES tb_evento(id_evento) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- Avaliação de artista
-- ------------------------------------------------------------

CREATE TABLE tb_avaliacao_artista (
    id_avaliacao_artista INT AUTO_INCREMENT PRIMARY KEY,
    numero_estrelas INT NOT NULL,
    usuario_id INT NOT NULL,
    artista_id INT NOT NULL,
    data_avaliacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (usuario_id, artista_id),

    FOREIGN KEY (usuario_id) REFERENCES tb_usuario(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (artista_id) REFERENCES tb_artista(id_artista) ON DELETE CASCADE
);

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO tb_genero (nome) VALUES
('Masculino'), ('Feminino'), ('Outro');

INSERT INTO tb_nacionalidade (nome) VALUES
('Brasileiro'), ('Argentino'), ('Americano');

INSERT INTO tb_tipo_redes_sociais (nome) VALUES
('Instagram'), ('Twitter'), ('YouTube'), ('TikTok');

INSERT INTO tb_status (nome) VALUES
('Pendente'), ('Aprovado'), ('Recusado'), ('Finalizado');

INSERT INTO tb_genero_musical (nome) VALUES
('Trap'), ('Funk'), ('Rap'), ('Drill');


INSERT INTO tb_endereco
(cep, cidade, estado, logradouro, numero, latitude, longitude)
VALUES
('06000-000', 'Osasco', 'SP', 'Av. dos Autonomistas', '1000', -23.532, -46.791),
('01000-000', 'São Paulo', 'SP', 'Av. Paulista', '1500', -23.561, -46.656),
('20000-000', 'Rio de Janeiro', 'RJ', 'Av. Atlântica', '200', -22.971, -43.182);


INSERT INTO tb_usuario
(nome, email, senha, cpf, data_nasc, nacionalidade_id, endereco_id, genero_id)
VALUES
('Pedro Henrique', 'pedro@email.com', '123', '11111111111', '2005-05-10', 1, 1, 1),
('Ana Silva', 'ana@email.com', '123', '22222222222', '2003-08-20', 1, 2, 2),
('Lucas Mendes', 'lucas@email.com', '123', '33333333333', '2000-01-15', 1, 1, 1),
('Marcos Souza', 'marcos@email.com', '123', '44444444444', '1998-11-02', 2, 3, 1),
('Julia Costa', 'julia@email.com', '123', '55555555555', '2002-07-25', 1, 2, 2);


INSERT INTO tb_foto (foto) VALUES
('user1.jpg'),
('user2.jpg'),
('user3.jpg'),
('evento1.jpg'),
('evento2.jpg');


INSERT INTO tb_usuario_foto VALUES
(1,1),
(2,2),
(3,3);

INSERT INTO tb_redes_sociais (link, tipo_id, usuario_id) VALUES
('instagram.com/pedro', 1, 1),
('twitter.com/pedro', 2, 1),
('instagram.com/ana', 1, 2),
('youtube.com/ana', 3, 2),
('tiktok.com/lucas', 4, 3);


INSERT INTO tb_artista (nome_artistico, usuario_id, descricao) VALUES
('phlitteboy', 1, 'Trap underground'),
('MC Ana', 2, 'Funk consciente'),
('Lil Mendes', 3, 'Rap e Drill');

INSERT INTO tb_organizador (usuario_id) VALUES
(4),
(5);


INSERT INTO tb_evento
(nome, descricao, local, data, hora_inicio, hora_fim, endereco_id)
VALUES
('Trap Night', 'Evento focado em trap', 'Arena SP', '2026-06-10', '20:00:00', '23:00:00', 2),
('Funk Fest', 'Baile funk oficial', 'Baile RJ', '2026-07-15', '22:00:00', '04:00:00', 3);


INSERT INTO tb_evento_organizador VALUES
(1,1, NOW()),
(2,2, NOW());


INSERT INTO tb_evento_foto VALUES
(4,1),
(5,2);

INSERT INTO tb_artista_genero_musical VALUES
(1,1),
(2,2),
(3,3),
(4,3);


INSERT INTO tb_evento_artista
(artista_id, evento_id, cache_esperado, cache_ofertado, cache_final)
VALUES
(1,1, 1000, 900, 900),
(2,2, 1500, 1500, 1500),
(3,1, 1200, 1000, 1000);


INSERT INTO tb_evento_artista_status
(evento_artista_id, status_id, data_hora)
VALUES
(1,1,NOW()),
(2,2,NOW()),
(3,1,NOW());


INSERT INTO tb_evento_status
(evento_id, status_id, data_hora)
VALUES
(1,1,NOW()),
(2,2,NOW());

INSERT INTO tb_avaliacao_evento (numero_estrelas, usuario_id, evento_id)
VALUES
(5,1,1),
(4,2,1),
(3,3,2);

INSERT INTO tb_avaliacao_artista (numero_estrelas, usuario_id, artista_id)
VALUES
(5,1,1),
(4,2,2),
(3,3,3);