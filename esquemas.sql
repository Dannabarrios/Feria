-- Creamos los usuarios
CREATE USER 'usuario1'@'%' IDENTIFIED BY 'Pass1';
CREATE USER 'usuario2'@'%' IDENTIFIED BY 'Pass2';
CREATE USER 'usuario3'@'%' IDENTIFIED BY 'Pass3';
CREATE USER 'admin_total'@'%' IDENTIFIED BY 'SuperPass123';

-- Permisos específicos por usuario
-- usuario1 -> solo accede a tabla clientes
GRANT SELECT, INSERT, UPDATE, DELETE ON Feria.clientes TO 'usuario1'@'%';

-- usuario2 -> solo accede a tabla ventas
GRANT SELECT, INSERT, UPDATE, DELETE ON Feria.ventas TO 'usuario2'@'%';

-- usuario3 -> solo accede a tabla productos
GRANT SELECT, INSERT, UPDATE, DELETE ON Feria.productos TO 'usuario3'@'%';

-- admin_total -> acceso total a todo el esquema Feria
GRANT ALL PRIVILEGES ON Feria.* TO 'admin_total'@'%' WITH GRANT OPTION;

-- Refrescar privilegios
FLUSH PRIVILEGES;
