CREATE DATABASE RetailProAudio;
USE RetailProAudio; 
CREATE TABLE Clientes(
id_cliente int NOT NULL PRIMARY KEY,
Nombre VARCHAR(50) NOT NULL,
Email VARCHAR(100) UNIQUE,
Fecha_registro DATE NOT NULL,
Direccion VARCHAR(70) NOT NULL,
Ciudad VARCHAR(70) NOT NULL,
);

SELECT * FROM Clientes;

CREATE TABLE Territorio(
id_territorio INT NOT NULL PRIMARY KEY,
Nombre_departamento VARCHAR(30) NOT NULL,
Region VARCHAR(30) NOT NULL,
);

CREATE TABLE Producto(
id_producto INT NOT NULL PRIMARY KEY,
Nombre_producto VARCHAR(50) NOT NULL,
Precio_unidad DECIMAL(10,2) NOT NULL,
Costo_unidad DECIMAL(10,2) NOT NULL,
);

CREATE TABLE Categoria(
id_categoria INT NOT NULL,
Nombre_categoria VARCHAR(70),
);

DROP TABLE CATEGORIA;

CREATE TABLE Categoria(
id_categoria INT NOT NULL PRIMARY KEY,
Nombre_categoria VARCHAR(70),
);

DROP TABLE Producto;

CREATE TABLE Producto(
id_producto INT NOT NULL PRIMARY KEY,
Nombre_producto VARCHAR(50) NOT NULL,
Precio_unidad DECIMAL(10,2) NOT NULL,
Costo_unidad DECIMAL(10,2) NOT NULL,
id_categoria INT NOT NULL,
CONSTRAINT FK_PRODUCTO_CATEGORIA 
FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
);

CREATE TABLE Ventas(
id_venta INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidad INT NOT NULL,
fecha_venta DATE NOT NULL,
id_territorio INT NOT NULL,
total_venta DECIMAL(10,2) NOT NULL,
canal_venta VARCHAR(30) NOT NULL,
precio_unitario DECIMAL(10,2) NOT NULL,
costo_total DECIMAL(10,2) NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
FOREIGN KEY (id_territorio) REFERENCES territorio(id_territorio),
);

DROP TABLE IF EXISTS VENTAS;
DROP TABLE IF EXISTS CLIENTES;
DROP TABLE IF EXISTS PRODUCTO;
DROP TABLE IF EXISTS CATEGORIA;
DROP TABLE IF EXISTS TERRITORIO;

-- 1. TABLA CATEGORIA
CREATE TABLE CATEGORIA (
id_categoria INT IDENTITY(1,1) PRIMARY KEY,
nombre_categoria VARCHAR(70) NOT NULL,
); 

-- 2. TABLA TERRITORIO
CREATE TABLE TERRITORIO (
id_territorio INT IDENTITY(1,1) PRIMARY KEY,
nombre_departamento VARCHAR(30) NOT NULL,
region VARCHAR(30) NOT NULL,
pais VARCHAR(30) NOT NULL CONSTRAINT DF_TERRITORIO_PAIS DEFAULT 'Uruguay'
);

-- 3. TABLA PRODUCTO
CREATE TABLE PRODUCTO (
id_producto INT IDENTITY(1,1) PRIMARY KEY,
nombre_producto VARCHAR(100) NOT NULL,
precio_unidad DECIMAL(10,2) NOT NULL,
costo_unidad DECIMAL(10,2) NOT NULL,
id_categoria INT NOT NULL,
CONSTRAINT FK_PRODUCTO_CATEGORIA 
FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
);

-- 4. TABLA CLIENTES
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

-- 5. TABLA VENTAS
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

ALTER TABLE PRODUCTO 
ADD activo BIT NOT NULL DEFAULT 1; -- 1;

USE RetailProAudio;

ALTER TABLE PRODUCTO 
ADD activo BIT NOT NULL DEFAULT 1; -- 1;





