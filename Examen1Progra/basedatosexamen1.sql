create database if not exists videojuegos;

CREATE TABLE juego(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    genero VARCHAR(50),
    plataforma VARCHAR(50),
    precio DECIMAL(10,2),
    imagen VARCHAR(255)
);
INSERT INTO juego(nombre, genero, plataforma, precio, imagen)
VALUES 
('Efootball 26', 'Deportes', 'PC', 39990, 'https://es.wikipedia.org/wiki/Archivo:EFootball_logo.svg'),

('Minecraft', 'Sandbox', 'PC', 29990, 'https://upload.wikimedia.org/wikipedia/en/5/51/Minecraft_cover.png'),

('GTA V', 'Acción', 'PC', 19990, 'https://www.stickpng.com/es/img/juegos/varios-videojuegos/grand-theft-auto-v-cinco');

USE videojuegos;

SELECT * FROM juego;