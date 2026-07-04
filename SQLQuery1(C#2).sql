SELECT DB_NAME() AS BaseActual;
SELECT COUNT(*) AS TotalProductos
FROM Productos;

SELECT * FROM Productos;
INSERT INTO Productos
(Nombre, Precio, Stock, FechaRegistro)
VALUES
('Prueba SQL Directa', 100, 20, GETDATE());

SELECT * FROM Ventas;

SELECT Id, Nombre, Stock
FROM Productos;

IF NOT EXISTS (SELECT 1 FROM Usuarios WHERE NombreUsuario = 'admin')
BEGIN
    INSERT INTO Usuarios (NombreUsuario, PasswordHash, PasswordSalt)
    VALUES ('admin', '', '');
END 