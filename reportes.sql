USE feria_tecnologica;

-- 1.PROMEDIO: duración promedio (en días) de las ferias
SELECT AVG(DATEDIFF(fecha_fin, fecha_inicio) + 1) AS promedio_dias_feria
FROM Feria;

-- 2) SUMA: total de asistencias
--  - total_registros: número de filas en Registro
--  - registros_a_charlas: filas con idCharla
--  - registros_a_demos:   filas con idDemostracion
--  - total_asistencias:   charlas + demos (si una fila tiene ambas, cuenta 2)
SELECT 
  COUNT(*)                      AS total_registros,
  COUNT(idCharla)               AS registros_a_charlas,
  COUNT(idDemostracion)         AS registros_a_demos,
  (COUNT(idCharla) + COUNT(idDemostracion)) AS total_asistencias
FROM Registro;


-- 3) Asistencia por charla (título, ponente, patrocinador, total)
SELECT ch.idCharla,
       ch.titulo,
       CONCAT(pe.nombre,' ',pe.apellido) AS ponente,
       em.nombre AS patrocinador,
       COUNT(r.idRegistro) AS asistentes
FROM Charla ch
JOIN Ponente po  ON po.idPonente = ch.idPonente
JOIN Persona pe  ON pe.idPersona = po.idPersona
LEFT JOIN Empresa em ON em.idEmpresa = ch.idEmpresa
LEFT JOIN Registro r  ON r.idCharla = ch.idCharla
GROUP BY ch.idCharla, ch.titulo, ponente, em.nombre
ORDER BY asistentes DESC, ch.fecha_hora;



-- 4) Empresas con stands, productos y responsables
SELECT e.idEmpresa, e.nombre,
       COUNT(DISTINCT s.idStand)       AS stands,
       COUNT(DISTINCT p.idProducto)    AS productos,
       COUNT(DISTINCT r.idResponsable) AS responsables
FROM Empresa e
LEFT JOIN Stand s    ON s.idEmpresa = e.idEmpresa
LEFT JOIN Producto p ON p.idStand   = s.idStand
LEFT JOIN Responsable r ON r.idResponsable = p.idResponsable
GROUP BY e.idEmpresa, e.nombre
ORDER BY stands DESC, productos DESC, responsables DESC;



-- 5) Registros por ciudad (Feria → Ciudad)
SELECT c.nombre AS ciudad,
       COUNT(*) AS registros
FROM Registro rg
JOIN Feria  f ON f.idFeria  = rg.idFeria
JOIN Ciudad c ON c.idCiudad = f.idCiudad
GROUP BY c.nombre
ORDER BY registros DESC, c.nombre;
