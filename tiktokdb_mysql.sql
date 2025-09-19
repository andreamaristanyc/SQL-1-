DROP DATABASE IF EXISTS TikTokDB;
CREATE DATABASE TikTokDB ;
USE TikTokDB;

CREATE TABLE Usuarios (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nombre_usuario VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    fecha_registro DATE NOT NULL,
    pais VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_usuario)
) ENGINE=InnoDB;

CREATE TABLE Videos (
    id_video INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    titulo VARCHAR(100),
    descripcion TEXT,
    fecha_publicacion DATE NOT NULL,
    duracion INT NOT NULL,
    PRIMARY KEY (id_video),
    CONSTRAINT fk_videos_usuario FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Comentarios (
    id_comentario INT NOT NULL AUTO_INCREMENT,
    id_video INT NOT NULL,
    id_usuario INT NOT NULL,
    texto TEXT NOT NULL,
    fecha_comentario DATE NOT NULL,
    PRIMARY KEY (id_comentario),
    CONSTRAINT fk_coment_video FOREIGN KEY (id_video) REFERENCES Videos(id_video) ON DELETE CASCADE,
    CONSTRAINT fk_coment_usuario FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE Likes (
    id_like INT NOT NULL AUTO_INCREMENT,
    id_video INT NOT NULL,
    id_usuario INT NOT NULL,
    fecha_like DATE NOT NULL,
    PRIMARY KEY (id_like),
    CONSTRAINT fk_like_video FOREIGN KEY (id_video) REFERENCES Videos(id_video) ON DELETE CASCADE,
    CONSTRAINT fk_like_usuario FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT uk_like UNIQUE (id_video, id_usuario)
) ENGINE=InnoDB;

CREATE TABLE Seguidores (
    id_seguidor INT NOT NULL AUTO_INCREMENT,
    id_usuario_seguidor INT NOT NULL,
    id_usuario_seguido INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    PRIMARY KEY (id_seguidor),
    CONSTRAINT fk_follow_seguidor FOREIGN KEY (id_usuario_seguidor) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_follow_seguido FOREIGN KEY (id_usuario_seguido) REFERENCES Usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT uk_follow UNIQUE (id_usuario_seguidor, id_usuario_seguido)
) ENGINE=InnoDB;

CREATE INDEX idx_videos_user ON Videos(id_usuario);
CREATE INDEX idx_coment_video ON Comentarios(id_video);
CREATE INDEX idx_like_video ON Likes(id_video);
CREATE INDEX idx_follow_seguido ON Seguidores(id_usuario_seguido);
CREATE INDEX idx_follow_seguidor ON Seguidores(id_usuario_seguidor);

INSERT INTO Usuarios (nombre_usuario, email, fecha_registro, pais) VALUES
('Juan',   'juan@mail.com',   '2023-01-15', 'España'),
('Maria',  'maria@mail.com',  '2023-02-10', 'México'),
('Carlos', 'carlos@mail.com', '2023-03-05', 'Argentina'),
('Ana',    'ana@mail.com',    '2023-04-12', 'Chile'),
('Pedro',  'pedro@mail.com',  '2023-05-20', 'Colombia');

INSERT INTO Videos (id_usuario, titulo, descripcion, fecha_publicacion, duracion) VALUES
(1, 'Baile en la calle', 'Un baile improvisado', '2023-06-01', 45),
(2, 'Nueva coreografía', 'Reto de baile', '2023-06-02', 60),
(3, 'Cover de guitarra', 'Canción favorita', '2023-06-03', 120),
(4, 'Rutina de ejercicio', 'Entrenamiento en casa', '2023-06-04', 300),
(5, 'Un día conmigo', 'Vlog del día', '2023-06-05', 180);

INSERT INTO Comentarios (id_video, id_usuario, texto, fecha_comentario) VALUES
(1, 2, 'Buen ritmo', '2023-06-06'),
(2, 1, 'Parece difícil', '2023-06-07'),
(3, 4, 'Muy bien', '2023-06-08'),
(4, 5, 'La haré mañana', '2023-06-09'),
(5, 3, 'Entretenido', '2023-06-10');

INSERT INTO Likes (id_video, id_usuario, fecha_like) VALUES
(1, 3, '2023-06-06'),
(2, 4, '2023-06-07'),
(3, 5, '2023-06-08'),
(4, 1, '2023-06-09'),
(5, 2, '2023-06-10');

INSERT INTO Seguidores (id_usuario_seguidor, id_usuario_seguido, fecha_inicio) VALUES
(1, 2, '2023-06-01'),
(2, 3, '2023-06-02'),
(3, 4, '2023-06-03'),
(4, 5, '2023-06-04'),
(5, 1, '2023-06-05');

SELECT * FROM Usuarios;
SELECT * FROM Videos;
SELECT * FROM Comentarios;
SELECT * FROM Likes;
SELECT * FROM Seguidores;

SELECT V.id_video, V.titulo, COUNT(L.id_like) AS total_likes
FROM Videos V
LEFT JOIN Likes L ON V.id_video = L.id_video
GROUP BY V.id_video, V.titulo
ORDER BY total_likes DESC, V.id_video;

SELECT U.nombre_usuario AS seguidor
FROM Seguidores S
JOIN Usuarios U ON S.id_usuario_seguidor = U.id_usuario
WHERE S.id_usuario_seguido = (
    SELECT id_usuario FROM Usuarios WHERE nombre_usuario = 'Juan'
);

SELECT U.id_usuario, U.nombre_usuario, COUNT(C.id_comentario) AS total_comentarios
FROM Usuarios U
JOIN Comentarios C ON U.id_usuario = C.id_usuario
GROUP BY U.id_usuario, U.nombre_usuario
ORDER BY total_comentarios DESC, U.id_usuario;
