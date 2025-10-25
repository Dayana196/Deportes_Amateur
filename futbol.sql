
CREATE DATABASE IF NOT EXISTS deportes_sql;
USE deportes_sql;

-- jugador
CREATE TABLE jugador (
    id_jugador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    categoria VARCHAR(50),
    posicion VARCHAR(50),
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

-- programa ....
CREATE TABLE programa_entrenamiento (
    id_programa INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    objetivos TEXT,
    fecha_inicio DATE,
    fecha_fin DATE
);

-- sesion entrenamiento
CREATE TABLE sesion_entrenamiento (
    id_sesion INT AUTO_INCREMENT PRIMARY KEY,
    id_programa_fk INT,
    fecha DATE,
    duracion INT,
    tipo VARCHAR(50),
    ubicacion VARCHAR(100),
    observaciones TEXT,
    FOREIGN KEY (id_programa_fk) REFERENCES programa_entrenamiento(id_programa)
        ON DELETE CASCADE
);

-- rendimiento del jugador
CREATE TABLE rendimiento_jugador (
    id_rendimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_jugador_fk INT,
    id_sesion_fk INT,
    asistencia BOOLEAN,
    velocidad DECIMAL(5,2),
    resistencia DECIMAL(5,2),
    tecnica DECIMAL(5,2),
    nota_general DECIMAL(5,2),
    FOREIGN KEY (id_jugador_fk) REFERENCES jugador(id_jugador)
        ON DELETE CASCADE,
    FOREIGN KEY (id_sesion_fk) REFERENCES sesion_entrenamiento(id_sesion)
        ON DELETE CASCADE
);

-- sede
CREATE TABLE sede (
    id_sede INT AUTO_INCREMENT PRIMARY KEY,
    nombre_sede VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    capacidad INT,
    ciudad VARCHAR(100)
);

-- evento deportivo
CREATE TABLE evento_deportivo (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_evento VARCHAR(100) NOT NULL,
    tipo_evento ENUM('Torneo', 'Amistoso') NOT NULL,
    fecha DATE,
    hora TIME,
    estado ENUM('Programado', 'En curso', 'Finalizado') DEFAULT 'Programado',
    id_sede_fk INT,
    FOREIGN KEY (id_sede_fk) REFERENCES sede(id_sede)
        ON DELETE SET NULL
);

-- equipo
CREATE TABLE equipo (
    id_equipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_equipo VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    entrenador VARCHAR(100)
);

-- patrocinador
CREATE TABLE patrocinador (
    id_patrocinador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(100),
    contacto VARCHAR(100)
);

-- personal
CREATE TABLE personal (
    id_personal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    rol ENUM('Árbitro', 'Comisario', 'Voluntario') NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(100)
);

-- recurso
CREATE TABLE recurso (
    id_recurso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    tipo VARCHAR(100),
    estado ENUM('Disponible', 'En mantenimiento', 'No disponible') DEFAULT 'Disponible',
    id_sede_fk INT,
    FOREIGN KEY (id_sede_fk) REFERENCES sede(id_sede)
        ON DELETE CASCADE
);


-- Jugador - Programa
CREATE TABLE jugador_programa (
    id_jugador_fk INT,
    id_programa_fk INT,
    fecha_inscripcion DATE,
    PRIMARY KEY (id_jugador_fk, id_programa_fk),
    FOREIGN KEY (id_jugador_fk) REFERENCES jugador(id_jugador)
        ON DELETE CASCADE,
    FOREIGN KEY (id_programa_fk) REFERENCES programa_entrenamiento(id_programa)
        ON DELETE CASCADE
);

-- Jugador - Evento
CREATE TABLE jugador_evento (
    id_jugador_fk INT,
    id_evento_fk INT,
    equipo_asignado VARCHAR(100),
    PRIMARY KEY (id_jugador_fk, id_evento_fk),
    FOREIGN KEY (id_jugador_fk) REFERENCES jugador(id_jugador)
        ON DELETE CASCADE,
    FOREIGN KEY (id_evento_fk) REFERENCES evento_deportivo(id_evento)
        ON DELETE CASCADE
);

-- Evento - Equipo
CREATE TABLE evento_equipo (
    id_evento_fk INT,
    id_equipo_fk INT,
    resultado VARCHAR(50),
    PRIMARY KEY (id_evento_fk, id_equipo_fk),
    FOREIGN KEY (id_evento_fk) REFERENCES evento_deportivo(id_evento)
        ON DELETE CASCADE,
    FOREIGN KEY (id_equipo_fk) REFERENCES equipo(id_equipo)
        ON DELETE CASCADE
);

-- Evento - Patrocinador
CREATE TABLE evento_patrocinador (
    id_evento_fk INT,
    id_patrocinador_fk INT,
    aporte DECIMAL(10,2),
    PRIMARY KEY (id_evento_fk, id_patrocinador_fk),
    FOREIGN KEY (id_evento_fk) REFERENCES evento_deportivo(id_evento)
        ON DELETE CASCADE,
    FOREIGN KEY (id_patrocinador_fk) REFERENCES patrocinador(id_patrocinador)
        ON DELETE CASCADE
);

-- Evento - Personal
CREATE TABLE evento_personal (
    id_evento_fk INT,
    id_personal_fk INT,
    funcion VARCHAR(100),
    PRIMARY KEY (id_evento_fk, id_personal_fk),
    FOREIGN KEY (id_evento_fk) REFERENCES evento_deportivo(id_evento)
        ON DELETE CASCADE,
    FOREIGN KEY (id_personal_fk) REFERENCES personal(id_personal)
        ON DELETE CASCADE
);
