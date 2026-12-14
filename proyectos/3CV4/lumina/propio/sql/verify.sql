-- LUMINA · verification queries (run in the Neon SQL editor or psql).
-- Replace the e-mail with the test account you registered from the public URL.

-- 1. The test user registered from https://lumina-omega-lemon.vercel.app/registro
SELECT u.id, u.nombre, u.apellido_paterno, u.correo, u.fecha_registro, t.descripcion AS tipo_cuenta
FROM usuarios AS u
JOIN tipo_usuario AS t ON t.id = u.fk_tipo_usuario
WHERE u.correo = 'prueba.lumina+p3@example.com';

-- 2. Same record by its primary key (use the id returned by query 1)
SELECT id, correo, fk_tipo_usuario FROM usuarios WHERE id = :id_prueba;

-- 3. Simulated premium payment for that user
SELECT p.id, p.fk_usuario, p.fecha_pago, p.monto
FROM pagos AS p
JOIN usuarios AS u ON u.id = p.fk_usuario
WHERE u.correo = 'prueba.lumina+p3@example.com';

-- 4. Catalogue query used by /catalogo: soundtrack songs of each production, in order
SELECT p.titulo AS produccion, pl.nombre AS playlist, pc.orden, c.titulo AS cancion, c.artista
FROM playlists AS pl
JOIN producciones AS p ON p.id = pl.fk_produccion
JOIN playlist_cancion AS pc ON pc.fk_playlist = pl.id
JOIN canciones AS c ON c.id = pc.fk_cancion
ORDER BY p.titulo, pc.orden;

-- 5. Report: accounts by type
SELECT t.descripcion, COUNT(u.id) AS usuarios
FROM tipo_usuario AS t LEFT JOIN usuarios AS u ON u.fk_tipo_usuario = t.id
GROUP BY t.descripcion ORDER BY t.descripcion;

-- 6. Validation: a duplicate e-mail must be rejected (UNIQUE usuarios.correo).
--    Expected: ERROR duplicate key value violates unique constraint "usuarios_correo_key"
-- INSERT INTO usuarios (nombre, apellido_paterno, correo, password, fk_tipo_usuario)
-- VALUES ('Duplicado', 'Prueba', 'prueba.lumina+p3@example.com', 'x', 1);
