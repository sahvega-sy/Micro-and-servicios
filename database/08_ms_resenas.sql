-- ms-resenas · base clstore_resenas
USE clstore_resenas;

CREATE TABLE IF NOT EXISTS resenas (
  id           BIGINT        NOT NULL AUTO_INCREMENT,
  producto_id  VARCHAR(100)  NOT NULL,                -- id en ms-productos (sin FK: otra base de datos)
  usuario      VARCHAR(100)  NOT NULL,                -- nombre visible del autor
  calificacion INT           NOT NULL,
  comentario   VARCHAR(1000) NOT NULL,
  fecha        DATE          NOT NULL,
  PRIMARY KEY (id),
  INDEX idx_resenas_producto (producto_id),
  CONSTRAINT chk_resenas_calificacion CHECK (calificacion BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed de reseñas (convertido desde supabase/seed_productos.sql). Solo se carga si la tabla está vacía.
INSERT INTO resenas (producto_id, usuario, calificacion, comentario, fecha)
SELECT * FROM (
  SELECT 'switchSports' AS producto_id, 'Camila L.' AS usuario, 4 AS calificacion, 'Perfecto para jugar en familia, los bolos son adictivos.' AS comentario, '2026-08-10' AS fecha
  UNION ALL
  SELECT 'expedition33', 'Matías K.', 5, 'Historia, musica y combate increibles. Un RPG que no hay que perderse.', '2026-09-02'
  UNION ALL
  SELECT 'nba2k', 'Felipe R.', 4, 'Los graficos son una locura y el modo carrera esta muy completo.', '2026-08-15'
  UNION ALL
  SELECT 'forzaHorizon', 'Luis P.', 5, 'Conducir por esos paisajes es una maravilla, muchisimos autos para elegir.', '2026-07-20'
  UNION ALL
  SELECT 'fifa', 'Javier V.', 4, 'Muy buena jugabilidad, ideal para jugar con amigos.', '2026-09-05'
  UNION ALL
  SELECT 'baldursGate3', 'Diego R.', 5, 'Cada decision importa. Cientos de horas y sigo descubriendo cosas.', '2026-08-12'
  UNION ALL
  SELECT 'eldenRing', 'Sofía T.', 5, 'Dificil pero justo. Explorar el mundo es una experiencia unica.', '2026-08-28'
  UNION ALL
  SELECT 'witcher3', 'Carlos M.', 5, 'Sigue siendo el mejor RPG de mundo abierto. Las misiones secundarias son geniales.', '2026-09-10'
  UNION ALL
  SELECT 'tlou2', 'Ana G.', 5, 'Una historia dura pero impresionante, con una jugabilidad muy pulida.', '2026-09-01'
  UNION ALL
  SELECT 'godOfWar', 'Tomás H.', 5, 'El combate se siente brutal y la historia de Kratos y Atreus es preciosa.', '2026-09-14'
  UNION ALL
  SELECT 'rdr2', 'Eduardo S.', 5, 'El mundo abierto mas vivo que he jugado. Arthur Morgan es un personajazo.', '2026-09-16'
  UNION ALL
  SELECT 'gta6', 'Fernanda B.', 5, 'Muy esperado, el mundo y los graficos son impresionantes.', '2026-09-18'
) AS semilla
WHERE NOT EXISTS (SELECT 1 FROM resenas);
