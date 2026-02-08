DROP DATABASE if EXISTS taller;
CREATE DATABASE if not exists taller;
USE taller;
DROP TABLE if EXISTS tareas;
CREATE TABLE if not exists tareas (
id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
descripcion VARCHAR(250),
fecha_limite DATE,
estado VARCHAR (50)
);
INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Terminar Proyecto', '2024-09-15','pendiente');
INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Revisar documentacion', '2024-09-12','en_progreso');
INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Enviar Informe', '2024-09-10','completada');
INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Preparar presentación', '2024-09-18','pendiente');
INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Actualizar base de datos', '2024-09-20','en_progreso');

SELECT * FROM taller.tareas;
SELECT descripcion, fecha_limite FROM taller.tareas;
SELECT * FROM taller.tareas WHERE estado = 'en_progreso';

INSERT INTO tareas (descripcion,fecha_limite,estado) 
VALUES('Comprar materiales', '2024-09-25','pendiente');

UPDATE tareas SET descripcion = 'Terminar Proyecto' WHERE id = 1;
UPDATE tareas SET estado = 'completada' WHERE id = 1;

DELETE FROM tareas WHERE id = 5;
