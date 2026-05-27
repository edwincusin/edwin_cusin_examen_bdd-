
DROP TABLE IF EXISTS proyecto_tecnologia;
DROP TABLE IF EXISTS proyectos;
DROP TABLE IF EXISTS tecnologias;

--CREAR TABLAS 
-- Tabla proyectos
CREATE TABLE proyectos(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    dias_estimados INTEGER NOT NULL CHECK (dias_estimados > 0)
);

-- Tabla tecnologias
CREATE TABLE tecnologias(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    categoria VARCHAR(30) NOT NULL
);


-- Tabla de rompimiento--------------------
CREATE TABLE proyecto_tecnologia(
    
    pt_proyecto_id_fk INTEGER NOT NULL,
    pt_tecnologia_id_fk INTEGER NOT NULL,
    
    CONSTRAINT proyecto_fk FOREIGN KEY (pt_proyecto_id_fk) REFERENCES proyectos(id),
        
    CONSTRAINT tecnologia_fk FOREIGN KEY (pt_tecnologia_id_fk) REFERENCES tecnologias(id),
    
    -- Llave compuesta
    CONSTRAINT proyecto_tecnologia_pk PRIMARY KEY (pt_proyecto_id_fk, pt_tecnologia_id_fk)
);

--INSERCIONES

-- Inserciones tabla proyectos
INSERT INTO proyectos(nombre, dias_estimados) VALUES
('Sistema Bancario', 120),
('App Delivery', 90),
('Plataforma Educativa', 150),
('Sistema Hospitalario', 180),
('Tienda Virtual', 75);

-- Inserciones tabla tecnologias
INSERT INTO tecnologias(nombre, categoria) VALUES
('Java', 'Backend'),
('React', 'Frontend'),
('PostgreSQL', 'Base de Datos'),
('Spring Boot', 'Backend'),
('Angular', 'Frontend');

-- Inserciones tabla proyectos_tecnologias
INSERT INTO proyecto_tecnologia(pt_proyecto_id_fk, pt_tecnologia_id_fk) VALUES
(1,1),
(1,3),
(2,2),
(2,3),
(3,1),
(3,2),
(4,1),
(4,4),
(5,2),
(5,5);


--======================================================================================
--	4.3 Consultas Relacionales (JOINs)
--======================================================================================


/*
-- Tecnologías por Proyecto: Obtener todas las tecnologías (nombre y categoría)
utilizadas en un proyecto específico (filtrando por el nombre del proyecto).*/

SELECT t.nombre AS tecnologia, t.categoria
FROM proyecto_tecnologia pt
INNER JOIN proyectos p ON pt.pt_proyecto_id_fk = p.id
INNER JOIN tecnologias t ON pt.pt_tecnologia_id_fk = t.id
WHERE p.nombre = 'Tienda Virtual';

/*
--Proyectos por Tecnología: Obtener la lista de proyectos (nombre y días estimados)
junto con la versión utilizada de una tecnología específica filtrando por su id.*/

SELECT p.nombre AS proyecto, p.dias_estimados, t.nombre AS tecnologia
FROM proyecto_tecnologia pt
INNER JOIN proyectos p  ON pt.pt_proyecto_id_fk = p.id
INNER JOIN tecnologias t ON pt.pt_tecnologia_id_fk = t.id
WHERE t.id = 1;

/*
--Reporte de Uso Tecnológico: Generar un reporte consolidado con el nombre de cada
tecnología y el número total de proyectos que la utilizan, ordenado de mayor a menor
uso (usando GROUP BY y COUNT).*/

SELECT t.nombre, count(pt.pt_tecnologia_id_fk) as numero_tecnologias
FROM proyecto_tecnologia pt
INNER JOIN  tecnologias t on t.id = pt.pt_tecnologia_id_fk
GROUP BY t.nombre
ORDER BY numero_tecnologias desc;



-- para probar

SELECT *FROM  tecnologias; 
SELECT *FROM  proyectos; 

