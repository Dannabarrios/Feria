---búsquedas por ciudad en ferias
CREATE INDEX idx_feria_ciudad_fecha
ON Feria (idCiudad, fecha_inicio, fecha_fin);

SELECT * FROM Feria
WHERE idCiudad = 2
  AND fecha_inicio >= '2025-09-01';

---registros de asistencia
CREATE INDEX idx_registro_visitante_charla
ON Registro (idVisitante, idCharla);

SELECT * FROM Registro
WHERE idVisitante = 5
  AND idCharla IS NOT NULL;


---productos en stands
CREATE INDEX idx_producto_stand_resp
ON Producto (idStand, idResponsable);

SELECT nombre, descripcion
FROM Producto
WHERE idStand = 3;

