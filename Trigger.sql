USE Feria_Tecnologica;

DELIMITER $$
DROP TRIGGER IF EXISTS trg_registro_validaciones $$
CREATE TRIGGER trg_registro_validaciones
BEFORE INSERT ON Registro
FOR EACH ROW
BEGIN
    DECLARE v_fh  DATETIME;
    DECLARE v_ini DATE;
    DECLARE v_fin DATE;

    -- Debe venir al menos una de las dos columnas
    IF NEW.idCharla IS NULL AND NEW.idDemostracion IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Registro inválido: idCharla o idDemostracion debe tener un valor.';
    END IF;

    -- Si hay charla, validar existencia y rango de fechas respecto a la feria
    IF NEW.idCharla IS NOT NULL THEN
        SELECT fecha_hora INTO v_fh FROM Charla WHERE idCharla = NEW.idCharla;
        IF v_fh IS NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No existe la charla indicada en el registro.';
        END IF;

        SELECT fecha_inicio, fecha_fin INTO v_ini, v_fin
          FROM Feria
         WHERE idFeria = NEW.idFeria;

        IF v_ini IS NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No existe la feria indicada en el registro.';
        END IF;

        IF DATE(v_fh) < v_ini OR DATE(v_fh) > v_fin THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La charla está fuera del rango de fechas de la feria.';
        END IF;
    END IF;
END $$
DELIMITER ;
