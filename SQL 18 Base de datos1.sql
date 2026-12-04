CREATE DATABASE IF NOT EXISTS produccion_bom_3fn;
USE produccion_bom_3fn;

CREATE TABLE Empleado (
    id_empleado VARCHAR(30) PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    Rol VARCHAR(60) NOT NULL
);

CREATE TABLE Linea_de_montaje (
    id_Codigo_linea VARCHAR(30) PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL,
    id_empleado VARCHAR(30) NOT NULL,
    capacidad_produccion INT NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    CONSTRAINT fk_linea_empleado
        FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Producto (
    id_Codigo_articulo VARCHAR(30) PRIMARY KEY,
    nombre_comercial VARCHAR(120) NOT NULL,
    descripcion VARCHAR(180),
    tiempo_fabricacion INT NOT NULL,
    tipo_producto VARCHAR(60) NOT NULL
);

CREATE TABLE Orden_de_Fabricacion (
    id_Numero_de_orden VARCHAR(30) PRIMARY KEY,
    fecha_de_emision DATE NOT NULL,
    cantidad_planificada INT NOT NULL,
    id_Codigo_linea VARCHAR(30) NOT NULL,
    id_Codigo_articulo VARCHAR(30) NOT NULL,
    CONSTRAINT fk_orden_linea
        FOREIGN KEY (id_Codigo_linea) REFERENCES Linea_de_montaje(id_Codigo_linea)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orden_producto
        FOREIGN KEY (id_Codigo_articulo) REFERENCES Producto(id_Codigo_articulo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Unidad (
    id_Unidad VARCHAR(30) PRIMARY KEY,
    cantidad_producida INT NOT NULL,
    fecha_producida DATE NOT NULL,
    estado VARCHAR(40) NOT NULL,
    id_Codigo_articulo VARCHAR(30) NOT NULL,
    CONSTRAINT fk_unidad_producto
        FOREIGN KEY (id_Codigo_articulo) REFERENCES Producto(id_Codigo_articulo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Inspeccion_de_calidad (
    id_inspeccion INT AUTO_INCREMENT PRIMARY KEY,
    id_Unidad VARCHAR(30) NOT NULL,
    cantidad_producida INT NOT NULL,
    fecha_de_produccion DATE NOT NULL,
    estado VARCHAR(40) NOT NULL,
    observaciones VARCHAR(200),
    CONSTRAINT fk_inspeccion_unidad
        FOREIGN KEY (id_Unidad) REFERENCES Unidad(id_Unidad)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Componente (
    id_codigo_componente VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(180),
    tipo_de_componente VARCHAR(60) NOT NULL,
    unidad_de_producto VARCHAR(30) NOT NULL
);

CREATE TABLE Composicion (
    id_codigo_componente VARCHAR(30) PRIMARY KEY,
    cantidad_necesaria DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_composicion_componente
        FOREIGN KEY (id_codigo_componente) REFERENCES Componente(id_codigo_componente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Detalle_BOM_producto (
    id_detalle_bom VARCHAR(30) PRIMARY KEY,
    id_Codigo_articulo VARCHAR(30) NOT NULL,
    id_codigo_componente VARCHAR(30) NOT NULL,
    CONSTRAINT fk_bom_producto
        FOREIGN KEY (id_Codigo_articulo) REFERENCES Producto(id_Codigo_articulo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_bom_componente
        FOREIGN KEY (id_codigo_componente) REFERENCES Componente(id_codigo_componente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Empleado (id_empleado, DNI, nombre, apellido, Rol) VALUES
    ('EMP-10', '31222333', 'Lucas', 'Gomez', 'Supervisor de Linea'),
    ('EMP-11', '34555666', 'Valeria', 'Rios', 'Inspectora de Calidad');

INSERT INTO Linea_de_montaje (id_Codigo_linea, descripcion, id_empleado, capacidad_produccion, ubicacion) VALUES
    ('LN-01', 'Linea Ensamblaje Principal', 'EMP-10', 250, 'Nave A - Sector 1'),
    ('LN-02', 'Linea Montaje Auxiliar', 'EMP-10', 150, 'Nave B - Sector 2');

INSERT INTO Producto (id_Codigo_articulo, nombre_comercial, descripcion, tiempo_fabricacion, tipo_producto) VALUES
    ('ART-100', 'Placa Controladora V2', 'Modulo electronico industrial', 45, 'Electronica'),
    ('ART-200', 'Gabinete Metalico Pro', 'Estructura de acero pintado', 60, 'Mecanica');

INSERT INTO Orden_de_Fabricacion (id_Numero_de_orden, fecha_de_emision, cantidad_planificada, id_Codigo_linea, id_Codigo_articulo) VALUES
    ('OF-501', '2026-12-01', 100, 'LN-01', 'ART-100'),
    ('OF-502', '2026-12-03', 80, 'LN-02', 'ART-200');

INSERT INTO Unidad (id_Unidad, cantidad_producida, fecha_producida, estado, id_Codigo_articulo) VALUES
    ('UND-01', 100, '2026-12-02', 'Aprobada', 'ART-100'),
    ('UND-02', 80, '2026-12-04', 'En revision', 'ART-200');

INSERT INTO Inspeccion_de_calidad (id_Unidad, cantidad_producida, fecha_de_produccion, estado, observaciones) VALUES
    ('UND-01', 100, '2026-12-02', 'Aprobada', 'Sin fallas detectadas'),
    ('UND-02', 80, '2026-12-04', 'Observada', 'Verificar terminacion superficial');

INSERT INTO Componente (id_codigo_componente, nombre, descripcion, tipo_de_componente, unidad_de_producto) VALUES
    ('CMP-01', 'Microcontrolador X1', 'Circuito integrado principal', 'Activo', 'unidad'),
    ('CMP-02', 'Chapa Galvanizada 1.5mm', 'Lamina de acero base', 'Materia Prima', 'kg');

INSERT INTO Composicion (id_codigo_componente, cantidad_necesaria) VALUES
    ('CMP-01', 2.00),
    ('CMP-02', 3.50);

INSERT INTO Detalle_BOM_producto (id_detalle_bom, id_Codigo_articulo, id_codigo_componente) VALUES
    ('BOM-01', 'ART-100', 'CMP-01'),
    ('BOM-02', 'ART-200', 'CMP-02');

SELECT * FROM Producto;

SELECT
    id_Numero_de_orden AS orden_fabricacion,
    fecha_de_emision AS fecha_emision,
    cantidad_planificada AS cantidad_meta,
    id_Codigo_linea AS linea
FROM Orden_de_Fabricacion;

SELECT DISTINCT tipo_producto
FROM Producto;

SELECT id_Codigo_linea, descripcion, capacidad_produccion, ubicacion
FROM Linea_de_montaje
WHERE capacidad_produccion >= 150 AND ubicacion LIKE '%Nave%';

SELECT id_codigo_componente, nombre, tipo_de_componente
FROM Componente
WHERE tipo_de_componente LIKE '%Materia%';

SELECT id_Unidad, cantidad_producida, estado
FROM Unidad
WHERE estado IS NOT NULL;

SELECT id_Codigo_articulo, nombre_comercial, tiempo_fabricacion
FROM Producto
ORDER BY tiempo_fabricacion DESC, id_Codigo_articulo ASC;

SELECT id_Numero_de_orden, fecha_de_emision, cantidad_planificada
FROM Orden_de_Fabricacion
ORDER BY cantidad_planificada DESC;

UPDATE Unidad
SET estado = 'Aprobada'
WHERE id_Unidad = 'UND-02';

UPDATE Composicion
SET cantidad_necesaria = 4.00
WHERE id_codigo_componente = 'CMP-02';

DELETE FROM Detalle_BOM_producto
WHERE id_detalle_bom = 'BOM-02';