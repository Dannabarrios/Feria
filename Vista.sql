USE Feria_Tecnologica;

CREATE OR REPLACE VIEW vw_asistencia_charla AS
SELECT
    ch.idCharla,
    ch.titulo,
    CONCAT(pe.nombre, ' ', pe.apellido) AS ponente,
    em.nombre AS patrocinador,
    COUNT(r.idRegistro) AS asistentes
FROM Charla ch
JOIN Ponente po   ON po.idPonente  = ch.idPonente
JOIN Persona pe   ON pe.idPersona  = po.idPersona
LEFT JOIN Empresa em ON em.idEmpresa = ch.idEmpresa
LEFT JOIN Registro r ON r.idCharla   = ch.idCharla
GROUP BY ch.idCharla, ch.titulo, pe.nombre, pe.apellido, em.nombre;
>>>>>>> 068043b (indices)
