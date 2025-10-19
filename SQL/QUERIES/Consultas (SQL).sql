-- 1. Obtener todos los clientes
SELECT id, nombre, email, direccion, telefono
FROM clientes;

-- 2. Obtener clientes cuyo correo contenga 'gmail.com'
SELECT nombre, email
FROM clientes
WHERE email LIKE '%gmail.com%';

-- 3. Listar todos los pedidos de "María Perez"
SELECT p.id AS pedido_id, p.fecha, p.estado, p.total
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
WHERE c.nombre = 'María Perez'
ORDER BY p.fecha DESC;

-- 4. Detalle de los productos de un pedido específico (pedido_id = 1)
SELECT 
    pi.id AS item_id,
    pr.nombre AS producto,
    pi.cantidad,
    pi.precio_unitario,
    (pi.cantidad * pi.precio_unitario) AS subtotal
FROM pedido_items pi
JOIN productos pr ON pi.producto_id = pr.id
JOIN pedidos p ON pi.pedido_id = p.id
WHERE p.id = 1;

-- 5. Cantidad total vendida y monto total por producto
SELECT 
    pr.id, 
    pr.nombre,
    SUM(pi.cantidad) AS total_vendido,
    SUM(pi.cantidad * pi.precio_unitario) AS monto_total
FROM pedido_items pi
JOIN productos pr ON pi.producto_id = pr.id
GROUP BY pr.id, pr.nombre
ORDER BY monto_total DESC;

