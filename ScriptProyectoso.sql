CREATE DATABASE proyecto_so;
USE proyecto_so;

CREATE TABLE empleados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    puesto VARCHAR(100),
    correo VARCHAR(100)
);
INSERT INTO empleados(nombre, puesto, correo)
VALUES
('Ana Lopez','Gerente','ana@empresa.local'),
('Carlos Ruiz','Soporte','carlos@empresa.local'),
('Maria Gomez','Analista','maria@empresa.local');

CREATE TABLE proyectos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT
);
INSERT INTO proyectos(nombre, descripcion)
VALUES
('Sistema Web','Portal institucional'),
('Monitoreo Linux','Control de recursos'),
('Backups','Respaldo automatizado');

CREATE TABLE tickets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asunto VARCHAR(100),
    estado VARCHAR(50)
);
INSERT INTO tickets(asunto, estado)
VALUES
('Error de acceso','Abierto'),
('Respaldo fallido','En Proceso'),
('Actualizacion Apache','Cerrado');

SELECT * FROM empleados;
SELECT * FROM proyectos;
SELECT * FROM tickets;





