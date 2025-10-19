-- INSERT
INSERT INTO clientes (nombre, email, direccion, telefono)
VALUES ('Juan López', 'juan.lopez@example.com', 'Av. Libertador 123, Santiago', '987654321');

INSERT INTO productos (nombre, descripcion, precio, stock)
VALUES ('Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 45000, 20);

INSERT INTO pedidos (cliente_id, fecha, estado, total)
VALUES (1, '2025-10-18', 'pendiente', 90000);

INSERT INTO pedido_items (pedido_id, producto_id, cantidad, precio_unitario)
VALUES (1, 2, 2, 45000); -- 2 auriculares a 45000 cada uno

INSERT INTO pagos (pedido_id, fecha_pago, metodo, monto)
VALUES (1, '2025-10-18', 'tarjeta', 90000);

-- UPDATE

UPDATE productos
SET stock = stock - 2
WHERE id = 2; -- auriculares vendidos

UPDATE clientes
SET direccion = 'Calle Nueva 456, Santiago'
WHERE id = 1;

UPDATE pedidos
SET estado = 'completado'
WHERE id = 1;

UPDATE pedidos p
SET total = (
    SELECT SUM(cantidad * precio_unitario) 
    FROM pedido_items 
    WHERE pedido_id = p.id
)
WHERE p.id = 1;


-- DELETE
DELETE FROM pedidos
WHERE id = 5 AND estado = 'cancelado';

DELETE FROM clientes
WHERE id = 10;

DELETE FROM productos
WHERE id = 3 AND stock = 0;














