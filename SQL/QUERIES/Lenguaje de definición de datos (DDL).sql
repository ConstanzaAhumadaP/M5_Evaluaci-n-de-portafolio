-- Crear base de datos
CREATE DATABASE IF NOT EXISTS tienda_online;
USE tienda_online;

-- Tabla CLIENTES
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    direccion VARCHAR(300),
    telefono VARCHAR(30)
);

-- Tabla PRODUCTOS
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    stock INT NOT NULL DEFAULT 0
);

-- Tabla PEDIDOS
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha DATE NOT NULL DEFAULT CURRENT_DATE,
    estado VARCHAR(30) NOT NULL DEFAULT 'pendiente',
    total DECIMAL(12,2) DEFAULT 0,
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (cliente_id)
        REFERENCES clientes(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Tabla PEDIDO_ITEMS
CREATE TABLE pedido_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_pedidos
        FOREIGN KEY (pedido_id)
        REFERENCES pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_items_productos
        FOREIGN KEY (producto_id)
        REFERENCES productos(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Tabla PAGOS
CREATE TABLE pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    fecha_pago DATE NOT NULL DEFAULT CURRENT_DATE,
    metodo VARCHAR(50),
    monto DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_pagos_pedidos
        FOREIGN KEY (pedido_id)
        REFERENCES pedidos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Agregar fecha de nacimiento a clientes
ALTER TABLE clientes
ADD fecha_nacimiento DATE;

-- Cambiar tipo de dato de stock en productos a SMALLINT
ALTER TABLE productos
MODIFY stock SMALLINT NOT NULL DEFAULT 0;

-- Asegurarse de que no haya dos pedidos con el mismo cliente y fecha
ALTER TABLE pedidos
ADD CONSTRAINT unique_cliente_fecha UNIQUE (cliente_id, fecha);

-- Eliminar columna fecha_nacimiento de clientes
ALTER TABLE clientes
DROP COLUMN fecha_nacimiento;

-- Crear índice para buscar clientes por email
CREATE INDEX idx_email_clientes ON clientes(email);

-- Crear índice para buscar pedidos por fecha
CREATE INDEX idx_fecha_pedidos ON pedidos(fecha);

-- Eliminar tabla pagos
DROP TABLE IF EXISTS pagos;

-- Eliminar toda la base de datos
DROP DATABASE IF EXISTS tienda_online;


