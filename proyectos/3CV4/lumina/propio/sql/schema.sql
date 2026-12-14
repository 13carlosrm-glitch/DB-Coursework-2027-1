-- LUMINA · PostgreSQL schema (DDL)
-- Matches the production database in Neon (PostgreSQL 18.7, database neondb),
-- read from pg_catalog on 2026-12-13: same tables, columns, types, defaults,
-- identity columns and constraints. Laravel's own `sessions` table is omitted.

-- Specialization of USUARIOS (disjoint): STANDARD / PREMIUM, stored as account types.
CREATE TABLE tipo_usuario (
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    descripcion     VARCHAR(150) NOT NULL,
    limite_resenias INTEGER CHECK (limite_resenias IS NULL OR limite_resenias >= 0),
    publicidad      BOOLEAN NOT NULL DEFAULT TRUE,
    dias            INTEGER NOT NULL DEFAULT 30 CHECK (dias > 0),
    paga            BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE usuarios (
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    apellido_paterno VARCHAR(100) NOT NULL,
    apellido_materno VARCHAR(100),
    correo           VARCHAR(150) NOT NULL UNIQUE,
    password         VARCHAR(255) NOT NULL,          -- bcrypt hash from Laravel
    fecha_registro   DATE NOT NULL DEFAULT CURRENT_DATE,
    fk_tipo_usuario  INTEGER NOT NULL REFERENCES tipo_usuario(id)
);

CREATE TABLE pagos (
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fk_usuario INTEGER NOT NULL REFERENCES usuarios(id),
    fecha_pago DATE NOT NULL DEFAULT CURRENT_DATE,
    monto      NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (monto >= 0)
);

CREATE TABLE obras (
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo           VARCHAR(200) NOT NULL,
    tipo_obra        VARCHAR(50) NOT NULL CHECK (tipo_obra IN ('Libro', 'Comic', 'Manga', 'Otro')),
    anio_publicacion INTEGER,
    descripcion      TEXT
);

CREATE TABLE autores (
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre           VARCHAR(150) NOT NULL,
    nacionalidad     VARCHAR(100),
    fecha_nacimiento DATE
);

CREATE TABLE obra_autor (
    fk_obra  INTEGER NOT NULL REFERENCES obras(id) ON DELETE CASCADE,
    fk_autor INTEGER NOT NULL REFERENCES autores(id) ON DELETE CASCADE,
    PRIMARY KEY (fk_obra, fk_autor)
);

-- Specialization of PRODUCCIONES (disjoint): PELICULA / SERIE.
-- Single table with discriminator tipo_produccion; duracion_minutos is used by
-- films and temporadas by series.
CREATE TABLE producciones (
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo           VARCHAR(200) NOT NULL,
    tipo_produccion  VARCHAR(20) NOT NULL CHECK (tipo_produccion IN ('Pelicula', 'Serie')),
    genero           VARCHAR(100),
    anio_estreno     INTEGER,
    sinopsis         TEXT,
    imagen           VARCHAR(500),
    duracion_minutos INTEGER,
    temporadas       INTEGER,
    fk_obra          INTEGER REFERENCES obras(id) ON DELETE SET NULL
);

CREATE TABLE resenias (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fk_usuario    INTEGER NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    fk_produccion INTEGER NOT NULL REFERENCES producciones(id) ON DELETE CASCADE,
    calificacion  INTEGER NOT NULL CHECK (calificacion >= 1 AND calificacion <= 5),
    comentario    TEXT NOT NULL,
    fecha_resenia DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (fk_usuario, fk_produccion)                -- one review per user and production
);

CREATE TABLE playlists (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre        VARCHAR(150) NOT NULL,
    descripcion   TEXT,
    fk_produccion INTEGER NOT NULL REFERENCES producciones(id) ON DELETE CASCADE
);

CREATE TABLE canciones (
    id                INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo            VARCHAR(200) NOT NULL,
    artista           VARCHAR(150) NOT NULL,
    duracion_segundos INTEGER,
    enlace            VARCHAR(500)
);

CREATE TABLE playlist_cancion (
    fk_playlist INTEGER NOT NULL REFERENCES playlists(id) ON DELETE CASCADE,
    fk_cancion  INTEGER NOT NULL REFERENCES canciones(id) ON DELETE CASCADE,
    orden       INTEGER,
    PRIMARY KEY (fk_playlist, fk_cancion)
);

-- Account types as stored in production (fk_tipo_usuario 1 = Estandar, 2 = Premium).
INSERT INTO tipo_usuario (descripcion, limite_resenias, publicidad, dias, paga) VALUES
    ('Estandar', 3,    TRUE,  30, FALSE),
    ('Premium',  NULL, FALSE, 30, TRUE);
