USE feria_tecnologica;

-- CIUDAD (10)
INSERT INTO Ciudad (idCiudad, nombre, departamento, pais) VALUES
(1,'Neiva','Huila','Colombia'),
(2,'Bogotá','Cundinamarca','Colombia'),
(3,'Medellín','Antioquia','Colombia'),
(4,'Cali','Valle del Cauca','Colombia'),
(5,'Bucaramanga','Santander','Colombia'),
(6,'Ibagué','Tolima','Colombia'),
(7,'Pereira','Risaralda','Colombia'),
(8,'Manizales','Caldas','Colombia'),
(9,'Barranquilla','Atlántico','Colombia'),
(10,'Popayán','Cauca','Colombia');

-- FERIA (10)
INSERT INTO Feria (idFeria, nom_feria, idCiudad, fecha_inicio, fecha_fin) VALUES
(1,'ExpoTech Huila 2025',1,'2025-09-10','2025-09-14'),
(2,'Feria Innovación Andina',2,'2025-10-01','2025-10-05'),
(3,'Summit IoT Pacífico',4,'2025-11-12','2025-11-15'),
(4,'Robótica al Parque',3,'2025-08-20','2025-08-23'),
(5,'AI Week Colombia',2,'2025-07-01','2025-07-04'),
(6,'Cloud & Data Fest',5,'2025-09-02','2025-09-04'),
(7,'EcoTech Expo',9,'2025-06-10','2025-06-12'),
(8,'VR/AR Immersion',6,'2025-12-01','2025-12-03'),
(9,'Ciberseguridad LATAM',2,'2025-05-15','2025-05-18'),
(10,'Tech Coffee Lab',1,'2025-10-20','2025-10-22');

-- TEMATICA (10)
INSERT INTO Tematica (idTematica, nombre) VALUES
(1,'Software'),
(2,'Hardware'),
(3,'IoT'),
(4,'Inteligencia Artificial'),
(5,'Robótica'),
(6,'Realidad Virtual/AR'),
(7,'Ciberseguridad'),
(8,'Cloud'),
(9,'Datos/Analytics'),
(10,'GreenTech');

-- PABELLON (10)  -- todos en Feria 1
INSERT INTO Pabellon (idPabellon, idFeria, idTematica, nombre) VALUES
(1,1,1,'Software A'),
(2,1,2,'Hardware A'),
(3,1,3,'IoT A'),
(4,1,4,'AI A'),
(5,1,5,'Robótica A'),
(6,1,6,'VR/AR A'),
(7,1,7,'Cyber A'),
(8,1,8,'Cloud A'),
(9,1,9,'Data A'),
(10,1,10,'GreenTech A');

-- EMPRESA (10)
INSERT INTO Empresa (idEmpresa, nombre) VALUES
(1,'El Tomo Tech'),
(2,'Huila Robotics'),
(3,'Andes Cloud'),
(4,'Pacífico IoT'),
(5,'Neural Cacao Lab'),
(6,'SENA Innovación'),
(7,'Teruel Devices'),
(8,'Data Huila'),
(9,'Café&Code SAS'),
(10,'Green Circuit SAS');

-- STAND (10)
INSERT INTO Stand (idStand, idEmpresa, idPabellon, nombre) VALUES
(1,1,1,'A01'),
(2,2,5,'R01'),
(3,3,8,'C01'),
(4,4,3,'I01'),
(5,5,4,'AI01'),
(6,6,1,'A02'),
(7,7,2,'H01'),
(8,8,9,'D01'),
(9,9,1,'A03'),
(10,10,10,'G01');

-- PERSONA (10)
INSERT INTO Persona (idPersona, nombre, apellido, dni, email, telefono) VALUES
(1,'Laura','Rojas','CC1001','laura1@demo.co','3001110001'),
(2,'Carlos','Mora','CC1002','carlos2@demo.co','3001110002'),
(3,'Diana','Guzmán','CC1003','diana3@demo.co','3001110003'),
(4,'Andrés','Quintero','CC1004','andres4@demo.co','3001110004'),
(5,'Mateo','López','CC1005','mateo5@demo.co','3001110005'),
(6,'Sofía','Prieto','CC1006','sofia6@demo.co','3001110006'),
(7,'Julian','Torres','CC1007','julian7@demo.co','3001110007'),
(8,'Paula','Vega','CC1008','paula8@demo.co','3001110008'),
(9,'Natalia','Rey','CC1009','natalia9@demo.co','3001110009'),
(10,'Camilo','Téllez','CC1010','camilo10@demo.co','3001110010');

-- RESPONSABLE (10)
INSERT INTO Responsable (idResponsable, idPersona) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10);

-- PRODUCTO (10)
INSERT INTO Producto (idProducto, idStand, idResponsable, nombre, descripcion) VALUES
(1,1,1,'App Trazabilidad Café','Software de trazabilidad'),
(2,2,2,'Brazo Robótico Barista','Robot sirve espresso'),
(3,3,3,'AndesCloud Mini','Nube privada portable'),
(4,4,4,'Kit IoT Finca','Sensores de humedad y clima'),
(5,5,5,'Clasificador AI','Clasifica granos por imágenes'),
(6,6,6,'SENA EduSuite','Suite educativa'),
(7,7,7,'Teruel Board V2','Placa de hardware'),
(8,8,8,'DataHuila ETL','Pipeline de datos'),
(9,9,9,'POS Café&Code','Punto de venta'),
(10,10,10,'Panel Solar Micro','Energía para fincas');

-- PONENTE (10)
INSERT INTO Ponente (idPonente, idPersona) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10);

-- CHARLA (10)
INSERT INTO Charla (idCharla, idPonente, idEmpresa, titulo, descripcion, fecha_hora) VALUES
(1,1,1,'Software para caficultores','Soluciones para trazabilidad de café','2025-09-10 10:00:00'),
(2,2,3,'Cloud en PyMEs','Migración y costos en la nube','2025-09-10 12:00:00'),
(3,3,4,'IoT en el campo','Red de sensores para fincas','2025-09-10 15:00:00'),
(4,4,5,'Visión por computadora en café','Clasificación por imagen','2025-09-11 09:00:00'),
(5,5,NULL,'Robótica accesible','Robots de bajo costo','2025-09-11 11:00:00'),
(6,6,6,'EdTech con SENA','Plataformas educativas','2025-09-11 14:00:00'),
(7,7,7,'Hardware local','Diseño de PCBs locales','2025-09-12 09:30:00'),
(8,8,8,'Analítica en Huila','ETL y dashboards','2025-09-12 11:30:00'),
(9,9,9,'POS para tiendas de café','Pagos y facturación','2025-09-12 14:30:00'),
(10,10,10,'Energía verde en fincas','Micro paneles solares','2025-09-13 10:30:00');

-- DEMOSTRACION (10)
INSERT INTO Demostracion (idDemostracion, titulo, descripcion) VALUES
(1,'Demo App Trazabilidad','Recorrido por la app'),
(2,'Robot Barista en vivo','Preparación de espresso'),
(3,'Nube privada en 5 min','Instalación express'),
(4,'Sensores IoT instalados','Lecturas en tiempo real'),
(5,'Clasificador AI','Inferencias con cámara'),
(6,'Suite educativa','Módulos de aprendizaje'),
(7,'Placa Teruel Board','Soldadura y test'),
(8,'ETL de café','Carga y transformación'),
(9,'POS en acción','Venta simulada'),
(10,'Micro Panel Solar','Generación y consumo');

-- TIPO VISITANTE (10)
INSERT INTO TipoVisitante (idTipo, descripcion) VALUES
(1,'general'),
(2,'estudiante'),
(3,'VIP'),
(4,'prensa'),
(5,'expositor'),
(6,'staff'),
(7,'cortesía'),
(8,'speaker'),
(9,'empresarial'),
(10,'invitado');

-- VISITANTE (10)
INSERT INTO Visitante (idVisitante, idPersona, idTipo) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,1),
(5,5,9),
(6,6,2),
(7,7,1),
(8,8,3),
(9,9,4),
(10,10,1);

-- REGISTRO (10)  -- mezcla charlas y demos; todos Feria=1
INSERT INTO Registro (idRegistro, idVisitante, idCharla, idDemostracion, idFeria) VALUES
(1,1,1,NULL,1),
(2,2,2,NULL,1),
(3,3,NULL,1,1),
(4,4,3,NULL,1),
(5,5,NULL,2,1),
(6,6,4,NULL,1),
(7,7,NULL,3,1),
(8,8,5,NULL,1),
(9,9,NULL,4,1),
(10,10,6,NULL,1);


USE feria_tecnologica;

-- 1) Extender fin de la feria 1
UPDATE Feria
SET fecha_fin = '2025-09-15'
WHERE idFeria = 1;

-- 2) Renombrar pabellón 1
UPDATE Pabellon
SET nombre = 'Software Central'
WHERE idPabellon = 1;

-- 3) Ajustar nombre del stand 9
UPDATE Stand
SET nombre = 'A03-POS'
WHERE idStand = 9;

-- 4) Corregir datos de contacto de la persona 4
UPDATE Persona
SET email = 'andres.quintero@demo.co', telefono = '3009998888'
WHERE idPersona = 4;

-- 5) Mejorar descripción del producto 8
UPDATE Producto
SET descripcion = 'Pipeline de datos con orquestación diaria y monitoreo'
WHERE idProducto = 8;


USE feria_tecnologica;

-- Quitar registros (hijos) antes de borrar padres
DELETE FROM Registro WHERE idRegistro = 8;   -- Visitante 8 en Charla 5
DELETE FROM Registro WHERE idRegistro = 9;   -- Visitante 9 en Demostración 4
DELETE FROM Registro WHERE idRegistro = 10;  -- Visitante 10 en Charla 6

-- Ahora ya puedo borrar esas filas padre sin conflicto
DELETE FROM Demostracion WHERE idDemostracion = 4;  -- ya sin registros
DELETE FROM Charla       WHERE idCharla       = 6;  -- ya sin registros

-- Borrado de visitante (sin registros ya)
DELETE FROM Visitante WHERE idVisitante = 8;

-- Borrado de producto y luego su stand (no hay cascadas, por eso el orden)
DELETE FROM Producto WHERE idProducto = 10;  -- dependía de Stand 10 / Responsable 10
DELETE FROM Stand    WHERE idStand    = 10;  -- ya sin productos
