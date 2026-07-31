USE liga_ssa;

-- 1. Actualizar tabla de usuarios para soportar Roles
ALTER TABLE usuarios ADD COLUMN rol ENUM('admin', 'super_admin') DEFAULT 'admin';
-- Actualizamos tu usuario temporal a Super Admin
UPDATE usuarios SET rol = 'super_admin' WHERE email = 'admin@liga.com';

-- 2. Tabla de Configuración General (Fase Regular vs Playoffs)
CREATE TABLE configuracion_liga (
    id INT PRIMARY KEY,
    fase_actual ENUM('regular', 'playoffs') DEFAULT 'regular',
    nombre_liga VARCHAR(100) DEFAULT 'Liga SSA',
    temporada_activa VARCHAR(20) DEFAULT '2025-1'
);
INSERT INTO configuracion_liga (id, fase_actual) VALUES (1, 'regular');

-- 3. Tabla de Banners (Portada)
CREATE TABLE banners (
    id INT AUTO_INCREMENT PRIMARY KEY,
    imagen VARCHAR(255),
    titulo VARCHAR(100),
    subtitulo VARCHAR(150),
    orden INT DEFAULT 0
);

-- 4. Tabla de Socios (Sponsors)
CREATE TABLE socios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    logo VARCHAR(255),
    tipo ENUM('oro', 'plata', 'bronce') DEFAULT 'bronce'
);

-- 5. Tabla de Avisos (Noticias)
CREATE TABLE avisos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150),
    contenido TEXT,
    fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Tabla de MVPs
CREATE TABLE mvps (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jugador_id INT,
    jornada_id INT, -- o fecha
    descripcion VARCHAR(255),
    FOREIGN KEY (jugador_id) REFERENCES jugadores(id)
);

-- 7. Estructura Básica de Playoffs (Soportar Horarios)
CREATE TABLE playoff_partidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    etapa ENUM('final', 'semifinal', 'cuartos') NOT NULL,
    equipo_local_id INT,
    equipo_visitante_id INT,
    goles_local INT DEFAULT 0,
    goles_visitante INT DEFAULT 0,
    fecha_hora DATETIME, -- Aquí manejamos los horarios
    lugar VARCHAR(100),
    estado ENUM('pendiente', 'jugado') DEFAULT 'pendiente',
    FOREIGN KEY (equipo_local_id) REFERENCES equipos(id),
    FOREIGN KEY (equipo_visitante_id) REFERENCES equipos(id)
);