USE Feria_Tecnologica;

DELIMITER $$
DROP PROCEDURE IF EXISTS sp_registrar_registro $$
CREATE PROCEDURE sp_registrar_registro(
    IN p_idVisitante INT,
    IN p_idFeria INT,
    IN p_idCharla INT,
    IN p_idDemostracion INT
)
BEGIN
    DECLARE v_ini DATE;
    DECLARE v_fin DATE;
    DECLARE v_fh  DATETIME;

    -- Debe venir al menos una de las dos columnas
    IF p_idCharla IS NULL AND p_idDemostracion IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Debe registrar a una charla o a una demostración (al menos una).';
    END IF;

    -- Visitante existe
    IF NOT EXISTS (SELECT 1 FROM Visitante WHERE idVisitante = p_idVisitante) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El visitante no existe.';
    END IF;

    -- Feria existe
    SELECT fecha_inicio, fecha_fin
      INTO v_ini, v_fin
      FROM Feria
     WHERE idFeria = p_idFeria;
    IF v_ini IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La feria indicada no existe.';
    END IF;

    -- Validar charla (existencia y fecha dentro del rango de la feria)
    IF p_idCharla IS NOT NULL THEN
        SELECT fecha_hora
          INTO v_fh
          FROM Charla
         WHERE idCharla = p_idCharla;

        IF v_fh IS NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La charla indicada no existe.';
        END IF;

        IF DATE(v_fh) < v_ini OR DATE(v_fh) > v_fin THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La charla no está dentro de las fechas de la feria.';
        END IF;

        -- Evitar doble registro del mismo visitante a la misma charla
        IF EXISTS (
            SELECT 1 FROM Registro
             WHERE idVisitante = p_idVisitante
               AND idCharla    = p_idCharla
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El visitante ya está registrado a esa charla.';
        END IF;
    END IF;

    -- Validar demostración (existencia) y evitar duplicado
    IF p_idDemostracion IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM Demostracion WHERE idDemostracion = p_idDemostracion) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La demostración indicada no existe.';
        END IF;

        IF EXISTS (
            SELECT 1 FROM Registro
             WHERE idVisitante     = p_idVisitante
               AND idDemostracion  = p_idDemostracion
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El visitante ya está registrado a esa demostración.';
        END IF;
    END IF;

    -- Insertar
    INSERT INTO Registro (idVisitante, idCharla, idDemostracion, idFeria)
    VALUES (p_idVisitante, p_idCharla, p_idDemostracion, p_idFeria);

    -- Devolver el id creado
    SELECT LAST_INSERT_ID() AS idRegistro_creado;
END $$
DELIMITER ;
