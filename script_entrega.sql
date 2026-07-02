-- 1. CREACIÓN DE TABLAS (DDL)
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    edad INT CONSTRAINT chk_edad_cliente CHECK (edad >= 18)
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) CONSTRAINT chk_precio_positivo CHECK (precio > 0),
    stock INT CONSTRAINT chk_stock_no_negativo CHECK (stock >= 0)
);

CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT CONSTRAINT chk_cantidad_vendida CHECK (cantidad > 0),
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_ventas_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- 2. CARGA DE DATOS (DML)
BEGIN;

INSERT INTO clientes (nombre, email, edad) VALUES 
('Carlos Gómez', 'carlos@email.com', 25),
('Ana Rodríguez', 'ana@email.com', 32),
('Luis Fernández', 'luis@email.com', 19),
('María Laura', 'maria@email.com', 41),
('Patricia Sosa', 'patricia@email.com', 28);

INSERT INTO productos (nombre_producto, categoria, precio, stock) VALUES 
('Alimento Perro Adulto 10kg', 'Mascotas', 45.50, 20),
('Shampoo para Gatos', 'Mascotas', 12.00, 15),
('Rascador Jirafa', 'Mascotas', 85.00, 5),
('Pelota de Goma Canina', 'Juguetes', 5.99, 50),
('Comedero de Acero Inoxidable', 'Accesorios', 15.25, 30);

INSERT INTO ventas (id_cliente, id_producto, cantidad) VALUES 
(1, 1, 1),
(2, 2, 2),
(3, 4, 3),
(4, 3, 1),
(5, 5, 2);

COMMIT;

-- 3. MANTENIMIENTO
UPDATE productos 
SET precio = precio * 1.10 
WHERE categoria = 'Mascotas';

DELETE FROM ventas 
WHERE id_venta = 5;
