--Parte 1: PostgreSQL Básico y Manipulación de Datos

-- � 1.1 Especificación de la Tabla vuelos

CREATE TABLE vuelos(
	id SERIAL PRIMARY KEY,
	codigo varchar(10) NOT NULL,
	precio_boleto NUMERIC(10,2) NOT NULL CHECK(precio_boleto >= 0),
	asientos_disponibles INTEGER NOT NULL CHECK(asientos_disponibles>=0)	
);

--🤖 1.2 Instrucciones de Uso de IA para Inserción de Datos

/*
Realiza 20 inserciones para la tabla vuelos utilizando INSERT INTO de forma multiple.

con las siguientes condiciones:
- El id no debe incluirse porque es SERIAL.
- El codigo debe tener valores diferentes.
- El precio_boleto debe ser mayor o igual a 0.
- Los asientos_disponibles deben ser mayores o iguales a 0.
- En asientos_disponibles tambien deben haber registros con valor 0.
- Usa datos tipo reales de vuelos.

Te comparto el script de la tabla creada de vuelos: 

codigo esta arriba
*/

INSERT INTO vuelos(codigo, precio_boleto, asientos_disponibles)
VALUES 
('UIO101', 120.50, 50),
('GYE202', 95.75, 40),
('CUE303', 150.00, 35),
('MEC404', 89.99, 3),
('LOH505', 110.25, 45),
('GPS606', 320.80, 2),
('UIO707', 210.40, 30),
('GYE808', 175.60, 1),
('CUE909', 99.50, 55),
('MEC111', 130.75, 48),
('LOH222', 145.30, 4),
('GPS333', 410.90, 15),
('UIO444', 185.00, 42),
('GYE555', 160.45, 0),
('CUE666', 140.20, 28),
('MEC777', 115.95, 5),
('LOH888', 98.40, 65),
('GPS999', 500.00, 12),
('UIO123', 220.70, 2),
('GYE321', 175.15, 33);


--1.3 Consultas SQL Requeridas

--1. Alerta de Vuelo Lleno: Un SELECT para obtener todos los vuelos que tengan menos de 5 asientos disponibles.

SELECT * FROM vuelos
WHERE asientos_disponibles < 5; 

--2. Incremento de Tarifas: Un UPDATE que incremente el precio_boleto en un 15% para un vuelo específico identificado por su id.
update vuelos
set precio_boleto=precio_boleto+(precio_boleto*15)/100
where id=2;


--Depuración de Rutas Canceladas: Un DELETE para eliminar los vuelos que tengan exactamente 0 asientos disponibles (vuelos completamente llenos o cerrados).
delete from vuelos 
where vuelos.asientos_disponibles =0;





--

DROP TABLE vuelos
select * from vuelos;