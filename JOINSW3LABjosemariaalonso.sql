-- Ejercicios de SQL - JOINS
use w3schools;
-- Obtener el nombre del cliente y la fecha de sus pedidos.
SELECT c.customer_name, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- Mostrar todos los clientes y, si tienen, los pedidos asociados.
SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Mostrar todas las órdenes y los clientes, si es que tienen.
SELECT o.order_id, o.order_date, o.status, c.customer_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id;

-- Obtener el número total de pedidos por cada cliente.
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Mostrar clientes que tienen más de 5 pedidos.
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 5;

-- Mostrar el total de pedidos por cliente para pedidos con estado 'Shipped'.
SELECT c.customer_name, COUNT(o.order_id) AS total_shipped
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id, c.customer_name;

-- Mostrar clientes con más de 3 pedidos que están en estado 'Pending'.
SELECT c.customer_name, COUNT(o.order_id) AS total_pending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Pending'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- Mostrar los clientes que han realizado pedidos en 2024.
SELECT DISTINCT c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE YEAR(o.order_date) = 2024;

-- Mostrar las órdenes de los clientes que viven en ciudades específicas.
SELECT o.order_id, o.order_date, c.customer_name, c.country
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country IN ('Spain', 'Germany'); 

-- Mostrar los clientes cuyos nombres comienzan con 'J'.
SELECT customer_name
FROM customers
WHERE customer_name LIKE 'J%';

-- Mostrar las órdenes realizadas entre el 1 de febrero de 2024 y el 30 de abril de 2024.
SELECT order_id, order_date, customer_id
FROM orders
WHERE order_date BETWEEN '2024-02-01' AND '2024-04-30';

-- Mostrar las órdenes con estado 'Pending' o 'Cancelled'.

SELECT order_id, customer_id, status
FROM orders
WHERE status IN ('Pending','Cancelled');

-- Mostrar los pedidos realizados por clientes de 'Madrid' con estado 'Shipped'.
SELECT o.order_id, o.order_date, c.customer_name, c.country
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.country = 'Spain' AND o.status = 'Shipped';

-- Mostrar todos los clientes y sus pedidos, incluyendo aquellos que no tienen pedidos en 2024.
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o 
  ON c.customer_id = o.customer_id
  AND YEAR(o.order_date) = 2024;

-- Mostrar los clientes que tienen más de 3 pedidos.
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- Mostrar los clientes que tienen más de 5 pedidos en estado 'Shipped'.
SELECT c.customer_name, COUNT(o.order_id) AS total_shipped
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 5;

-- Mostrar el número de pedidos por cliente y estado.
SELECT c.customer_name, o.status, COUNT(o.order_id) AS total
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, o.status;

-- Mostrar el nombre del cliente y un mensaje dependiendo del estado de sus pedidos.
SELECT c.customer_name,
       o.order_id,
       CASE o.status
           WHEN 'Shipped' THEN 'Pedido enviado ✅'
           WHEN 'Pending' THEN 'Pedido pendiente ⏳'
           WHEN 'Cancelled' THEN 'Pedido cancelado ❌'
           ELSE 'Estado desconocido'
       END AS mensaje
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
