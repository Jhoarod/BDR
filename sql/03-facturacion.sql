USE FacturacionArticulos;

CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

CREATE TABLE Producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    descripcion VARCHAR(200),
    stock int,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE HistorialPrecio (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_vigencia DATE NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(12,2),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_factura INT NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    metodo_pago VARCHAR(50),
    FOREIGN KEY (id_factura) REFERENCES Factura(id_factura)
);

CREATE TABLE DetalleFactura (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_factura INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (id_factura) REFERENCES Factura(id_factura),
    FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);





INSERT INTO Cliente (nombre, email, telefono) VALUES
('Carlos Pérez', 'carlos@gmail.com', '3001112222'),
('Ana López', 'ana@gmail.com', '3002223333'),
('Juan Torres', 'juan@gmail.com', '3003334444'),
('Marta Rojas', 'marta@gmail.com', '3004445555'),
('Luis Díaz', 'luis@gmail.com', '3005556666'),
('Camila Castro', 'camila@gmail.com', '3006667777'),
('Diego Gómez', 'diego@gmail.com', '3007778888'),
('Paola Reyes', 'paola@gmail.com', '3008889999'),
('Fernando Ruiz', 'fernando@gmail.com', '3011112222'),
('Laura Sánchez', 'laura@gmail.com', '3012223333');

INSERT INTO Categoria (nombre_categoria) VALUES
('Electrodomésticos'),
('Hogar'),
('Tecnología'),
('Audio y Video'),
('Pequeños Hogares');

INSERT INTO Producto (nombre_producto, id_categoria, descripcion, stock) VALUES
('Televisor Samsung 55"', 4, 'Smart TV 4K',),
('Lavadora LG 20kg', 2, 'Carga frontal',),
('Refrigerador Mabe 400L', 2, 'Doble puerta',),
('Microondas Panasonic', 5, '1200W',),
('Computador Portátil HP', 3, 'Intel i7, 16GB RAM',),
('Celular iPhone 13', 3, '128GB, Azul',),
('Aspiradora Electrolux', 5, '800W',),
('Barra de Sonido Sony', 4, '5.1 canales',),
('Consola PlayStation 5', 3, 'Edición estándar',),
('Batidora Oster', 5, '600W',);

INSERT INTO HistorialPrecio (id_producto, precio, fecha_vigencia) VALUES
(1, 2500000, '2023-01-01'),
(1, 2300000, '2023-06-01'),
(1, 2200000, '2024-01-01'),
(2, 1800000, '2023-02-01'),
(2, 1750000, '2024-01-01'),
(3, 2000000, '2023-03-01'),
(3, 1900000, '2024-01-01'),
(4, 500000, '2023-04-01'),
(5, 3500000, '2023-05-01'),
(5, 3200000, '2024-01-01');

INSERT INTO Factura (id_cliente, fecha, total) VALUES
(1, '2024-02-10', 2200000),
(2, '2024-02-12', 1750000),
(3, '2024-02-15', 500000),
(4, '2024-02-18', 3200000),
(5, '2024-02-20', 1900000);


-- Detalles de Facturas
INSERT INTO DetalleFactura (id_factura, id_producto, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 1, 2200000, 2200000),
(2, 2, 1, 1750000, 1750000),
(3, 4, 1, 500000, 500000),
(4, 5, 1, 3200000, 3200000),
(5, 3, 1, 1900000, 1900000);

-- Pagos
INSERT INTO Pago (id_factura, monto, fecha_pago, metodo_pago) VALUES
(1, 2200000, '2024-02-11', 'Tarjeta Crédito'),
(2, 1750000, '2024-02-12', 'Efectivo'),
(3, 500000, '2024-02-15', 'Transferencia'),
(4, 3200000, '2024-02-18', 'Tarjeta Débito'),
(5, 1900000, '2024-02-20', 'Efectivo');


DELIMITER //

CREATE PROCEDURE sp_AgregarProducto(
    IN nombre_producto VARCHAR(100),
    IN id_categoria INT,
    IN descripcion VARCHAR(200),
    IN stock INT,
    IN precio DECIMAL(10,2)
)
BEGIN
    DECLARE id_producto INT;

    
    INSERT INTO Producto (nombre_producto, id_categoria, descripcion, stock)
    VALUES (nombre_producto, id_categoria, descripcion, stock);

    SET id_producto = LAST_INSERT_ID();

    INSERT INTO HistorialPrecio (id_producto, precio, fecha_vigencia)
    VALUES (id_producto, precio, NOW());
END //

DELIMITER ;

/*CALL sp_AgregarProducto('Monitores de sonido', 3, 'Monitores de sonido LG', 50, 4500);*/





/*
CREATE OR ALTER PROCEDURE sp_AgregarProducto
    @nombre_producto VARCHAR(100),
    @id_categoria INT,
    @descripcion VARCHAR(200),
    @stock INT,
    @precio DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    -- Insertamos el producto
    INSERT INTO Producto (nombre_producto, id_categoria, descripcion, stock)
    VALUES (@nombre_producto, @id_categoria, @descripcion, @stock);

    DECLARE @id_producto INT = SCOPE_IDENTITY();

    -- Insertamos el precio inicial en el historial
    INSERT INTO HistorialPrecio (id_producto, precio, fecha_vigencia)
    VALUES (@id_producto, @precio, GETDATE());
END;

*/


DELIMITER //

CREATE PROCEDURE sp_ActualizarPrecioProducto(
    IN id_producto INT,
    IN nuevo_precio DECIMAL(10,2)
)
BEGIN
   
    UPDATE Precio_Producto
    SET estado = 0
    WHERE id_producto = id_producto AND estado = 1;

   
    INSERT INTO Precio_Producto (id_producto, precio, fecha_inicio, estado) 
    VALUES (id_producto, nuevo_precio, NOW(), 1);

    SELECT CONCAT('Precio actualizado correctamente para el producto ', id_producto) AS mensaje;
END //

DELIMITER ;

/*CALL sp_ActualizarPrecioProducto(5, 5200.00);
*/

/* select * from precio_producto*/












/*
CREATE PROCEDURE sp_ActualizarPrecioProducto
    @id_producto INT,
    @nuevo_precio DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    -- Marcar el precio vigente como histórico
    UPDATE Precio_Producto
    SET estado = 0
    WHERE id_producto = @id_producto AND estado = 1;

    -- Insertar nuevo precio como vigente
    INSERT INTO Precio_Producto (id_producto, precio, fecha_inicio, estado)
    VALUES (@id_producto, @nuevo_precio, GETDATE(), 1);

    PRINT 'Precio actualizado correctamente para el producto ' + CAST(@id_producto AS VARCHAR);
END;*/
