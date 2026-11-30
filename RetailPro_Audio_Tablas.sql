-- ============================================================================
-- PROYECTO: RetailPro Audio Uruguay
-- ENTREGABLE: Pre-entrega 3 - Script de Base de Datos Relacional
-- AUTORA: Lucía Baubeta
-- ============================================================================
USE RetailProAudio;
--1 DROP TABLES (En sentido inverso a sus dependencias)
DROP TABLE IF EXISTS VENTAS;
DROP TABLE IF EXISTS CLIENTES;
DROP TABLE IF EXISTS PRODUCTO;
DROP TABLE IF EXISTS CATEGORIA;
DROP TABLE IF EXISTS TERRITORIO;
-- ============================================================================
--2 CREATE TABLES 
-- 1. Tabla CATEGORIA (Dimensión)
CREATE TABLE CATEGORIA (
id_categoria INT IDENTITY(1,1) PRIMARY KEY,
nombre_categoria VARCHAR(70) NOT NULL
);
-- Tabla territorio (dimensión)
CREATE TABLE TERRITORIO (
id_territorio INT IDENTITY(1,1) PRIMARY KEY,
nombre_departamento VARCHAR(30) NOT NULL,
region VARCHAR(30) NOT NULL,
pais VARCHAR(30) NOT NULL CONSTRAINT DF_TERRITORIO_PAIS DEFAULT 'Uruguay'
);

-- Tabla producto (dimensión)
CREATE TABLE PRODUCTO (
id_producto INT IDENTITY(1,1) PRIMARY KEY,
nombre_producto VARCHAR(100) NOT NULL,
precio_unidad DECIMAL(10,2) NOT NULL,
costo_unidad DECIMAL(10,2) NOT NULL,
activo BIT NOT NULL DEFAULT 1,
id_categoria INT NOT NULL,
CONSTRAINT FK_PRODUCTO_CATEGORIA 
FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
);

--- Tabla clientes (dimensión)
CREATE TABLE CLIENTES (
id_cliente INT IDENTITY(1,1) PRIMARY KEY,
nombre VARCHAR(80) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
id_territorio INT NOT NULL,
tipo_cliente VARCHAR(50) NOT NULL,
fecha_registro DATE NOT NULL,
direccion VARCHAR(70) NOT NULL,
ciudad VARCHAR(70) NOT NULL,
CONSTRAINT FK_CLIENTES_TERRITORIO 
FOREIGN KEY (id_territorio) REFERENCES TERRITORIO(id_territorio)
);

--- Tabla ventas (tabla de hechos)
-- ============================================================================
-- PROYECTO: RetailPro Audio Uruguay
-- ENTREGABLE: Pre-entrega 3 - Script de Base de Datos Relacional
-- AUTORA: Lucía Baubeta
-- ============================================================================

USE RetailProAudio;
GO

-- ============================================================================
-- SECCIÓN 1 — DROP TABLES (en orden inverso a sus dependencias)
-- ============================================================================
DROP TABLE IF EXISTS VENTAS;
DROP TABLE IF EXISTS CLIENTES;
DROP TABLE IF EXISTS PRODUCTO;
DROP TABLE IF EXISTS CATEGORIA;
DROP TABLE IF EXISTS TERRITORIO;
GO

-- ============================================================================
-- SECCIÓN 2 — CREATE TABLES (Definición de tablas y restricciones)
-- ============================================================================

-- 1. Tabla CATEGORIA (Dimensión)
CREATE TABLE CATEGORIA (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    nombre_categoria VARCHAR(70) NOT NULL
);

-- 2. Tabla TERRITORIO (Dimensión)
CREATE TABLE TERRITORIO (
    id_territorio INT IDENTITY(1,1) PRIMARY KEY,
    nombre_departamento VARCHAR(30) NOT NULL,
    region VARCHAR(30) NOT NULL,
    pais VARCHAR(30) NOT NULL CONSTRAINT DF_TERRITORIO_PAIS DEFAULT 'Uruguay'
);

-- 3. Tabla PRODUCTO (Dimensión)
CREATE TABLE PRODUCTO (
    id_producto INT IDENTITY(1,1) PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio_unidad DECIMAL(10,2) NOT NULL,
    costo_unidad DECIMAL(10,2) NOT NULL,
    activo BIT NOT NULL DEFAULT 1,
    id_categoria INT NOT NULL,
    CONSTRAINT FK_PRODUCTO_CATEGORIA 
        FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
);

-- 4. Tabla CLIENTES (Dimensión)
CREATE TABLE CLIENTES (
id_cliente INT IDENTITY(1,1) PRIMARY KEY,
nombre VARCHAR(80) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
id_territorio INT NOT NULL,
tipo_cliente VARCHAR(50) NOT NULL,
fecha_registro DATE NOT NULL,
direccion VARCHAR(70) NOT NULL,
ciudad VARCHAR(70) NOT NULL,
CONSTRAINT FK_CLIENTES_TERRITORIO 
FOREIGN KEY (id_territorio) REFERENCES TERRITORIO(id_territorio)
);

-- 5. Tabla VENTAS (Tabla de hechos)
CREATE TABLE VENTAS (
    id_venta INT IDENTITY(1,1) PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    id_territorio INT NOT NULL,
    canal_venta VARCHAR(30) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    total_venta DECIMAL(10,2) NOT NULL,
    costo_total DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_VENTAS_CLIENTES 
        FOREIGN KEY (id_cliente) REFERENCES CLIENTES(id_cliente),
    CONSTRAINT FK_VENTAS_PRODUCTO 
        FOREIGN KEY (id_producto) REFERENCES PRODUCTO(id_producto),
    CONSTRAINT FK_VENTAS_TERRITORIO 
        FOREIGN KEY (id_territorio) REFERENCES TERRITORIO(id_territorio)
);

-- 3 INSERT DATA
-- Insertar categorias 
INSERT INTO CATEGORIA (nombre_categoria) VALUES 
('Audio de Consumo'),
('Audio Pro & Creator'),
('Audio Home / Hi-Fi'),
('Accesorios');

-- Insertar territorios departamento y region
INSERT INTO TERRITORIO (nombre_departamento, region) VALUES
('Montevideo', 'Área Metropolitana'),
('Canelones', 'Área Metropolitana'),
('San José', 'Área Metropolitana'),
('Maldonado', 'Este'),
('Salto', 'Litoral'),
('Rivera', 'Norte'),
('Artigas', 'Norte'),
('Rocha', 'Este'),
('Paysandú', 'Litoral');

-- Insertar productos 
INSERT INTO PRODUCTO (nombre_producto, precio_unidad, costo_unidad, id_categoria) VALUES
('Auriculares In-Ear Bluetooth', 1500.00, 800.00, 1),
('Auriculares Over-Ear Pro', 4500.00, 2500.00, 2),
('Micrófono Streamer Podcaster', 6200.00, 3400.00, 2),
('Parlante Hi-Fi Bluetooth', 12500.00, 7000.00, 3),
('Barra de Sonido Home Theater', 9800.00, 5500.00, 3),
('Kit Cables & Soportes Pro', 1200.00, 500.00, 4),
('Auriculares Headset Streamer Pro', 4800.00, 3800.00, 2),
('Micrófono Clip-On', 1200.00, 900.00, 2),
('Brazo Articulado & Filtro Anti-Pop', 1600.00, 1150.00, 4);

-- Insertar clientes
INSERT INTO CLIENTES (nombre, email, id_territorio, tipo_cliente, fecha_registro, direccion, ciudad) VALUES
('AudioStore MVD', 'contacto@audiostoremvd.uy', 1, 'Tienda Especializada', '2025-01-15', 'Av. 18 de Julio 1420', 'Montevideo'),
('ML SoundReseller', 'ventas@mlsound.com.uy', 1, 'Reseller E-Commerce', '2025-02-10', 'Cuareim 1250', 'Montevideo'),
('ElectroRío Canelones', 'ventas@electrorio.com.uy', 2, 'Retailer Tradicional', '2025-03-10', 'Av. Giannattasio 8500', 'Ciudad de la Costa'),
('SoundMarket Este', 'info@soundmarket.uy', 4, 'Reseller E-Commerce', '2025-05-20', 'Av. Gorlero 520', 'Punta del Este'),
('Estudio Litoral', 'compras@estudiolitoral.uy', 5, 'Productora / Pro', '2025-06-05', 'Uruguay 310', 'Salto'),
('TechNorte Rivera', 'contacto@technorte.com.uy', 6, 'Retailer Tradicional', '2025-08-12', 'Sarandí 405', 'Rivera'),
('UY Digital Shop', 'ventas@uydigital.com.uy', 1, 'Reseller E-Commerce', '2025-09-01', 'Canelones 980', 'Montevideo'),
('San José Audio Store', 'contacto@sanjoseaudio.com.uy', 3, 'Retailer Tradicional', '2025-10-05', 'Asamblea 540', 'San José de Mayo'),
('Rocha Sound Reseller', 'ventas@rochasound.uy', 8, 'Reseller E-Commerce', '2025-10-18', 'Av. 25 de Agosto 112', 'Rocha'),
('Artigas Tech Pro', 'compras@artigastech.com.uy', 7, 'Tienda Especializada', '2025-11-02', 'Lecueder 310', 'Artigas'),
('Paysandú Digital Shop', 'contacto@paysandudigital.uy', 9, 'Reseller E-Commerce', '2025-11-20', '18 de Julio 890', 'Paysandú');

--Insertar ventas
INSERT INTO VENTAS (fecha_venta, id_cliente, id_producto, id_territorio, canal_venta, cantidad, precio_unitario, total_venta, costo_total) VALUES
('2026-01-10', 1, 4, 1, 'Tienda Física', 2, 12500.00, 25000.00, 14000.00),
('2026-01-12', 2, 1, 1, 'E-Commerce',   10,  1500.00, 15000.00,  8000.00),
('2026-01-25', 4, 7, 4, 'E-Commerce',    5,  4800.00, 24000.00, 19000.00),
('2026-02-05', 3, 5, 2, 'Tienda Física', 1,  9800.00,  9800.00,  5500.00),
('2026-02-18', 5, 3, 5, 'E-Commerce',    3,  6200.00, 18600.00, 10200.00),
('2026-03-01', 1, 2, 1, 'Tienda Física', 4,  4500.00, 18000.00, 10000.00),
('2026-03-15', 7, 8, 1, 'E-Commerce',   12,  1200.00, 14400.00, 10800.00),
('2026-03-22', 9, 9, 8, 'E-Commerce',   10,  1600.00, 16000.00, 11500.00),
('2026-04-05', 6, 1, 6, 'Tienda Física', 5,  1500.00,  7500.00,  4000.00),
('2026-04-12', 8, 6, 3, 'Tienda Física', 8,  1200.00,  9600.00,  4000.00),
('2026-04-20', 11, 4, 9, 'E-Commerce',   2, 12500.00, 25000.00, 14000.00),
('2026-05-02', 10, 3, 7, 'Tienda Física', 2,  6200.00, 12400.00,  6800.00);

---- 4 VALIDACION DE CARGA- CONSULTAS (SELECT)
SELECT * FROM CATEGORIA
SELECT * FROM PRODUCTO
SELECT * FROM TERRITORIO
SELECT * FROM CLIENTES
SELECT * FROM VENTAS
---------------------------------------------
