-- Mostrar datos de una tabla en particular
SELECT * FROM productos;

-- mostrar columnas específicas de una tabla
SELECT producto_id, stock FROM productos;

-- Para filtrar información:
SELECT * FROM productos WHERE stock > 10;

-- para buscar información que cumpla alguna característica: 
SELECT cargo FROM empleados WHERE cargo=' ' OR cargo= ' ';

-- para buscar información que cumpla todas las característica: 
SELECT cargo FROM empleados WHERE cargo=' ' AND cargo= ' ';

-- Buscar caracteres en una cadena de texto que comience con:
SELECT * FROM productos LIKE 'Char%'

-- Buscar caracteres en una cadena de texto que termine con:
SELECT * FROM productos LIKE '&char'
-- ILIKE si no se si tiene mayus o minus

--Buscar elementos entre valores(intervalos cerrados):
SELECT * FROM productos WHERE stock BETWEEN min AND max

-- Ordenar de mayor a menor:
SELECT * FROM productos WHERE stock < 30 ORDER BY precio DESC;

-- Ordenar de menor a mayor:
SELECT * FROM productos WHERE stock < 30 ORDER BY precio ASC;

-- Ordenar de menor a mayor o mayor a menor varias columnas:
SELECT * FROM productos WHERE stock < 30 ORDER BY precio ASC, stock DESC;

-- Mostrar los primeros n elementos (LIMIT):
SELECT * FROM productos WHERE precio > 30 ORDER BY precio DESC LIMIT 5;

-- Mostrar elementos desde y hasta una posición (LIMIT + OFFSET):
SELECT * FROM productos WHERE precio > 30 
ORDER BY precio DESC LIMIT [cuantos] OFFSET [desde + 1];

-- Concatenar columnas con CONCAT
SELECT CONCAT(nombre, ' ', apellido) AS nombre_completo FROM empleados

-- Función len (LENGTH)
SELECT LENGTH(nombre) AS nro_de_letras FROM empleados;

-- Función ROUND
SELECT ROUND(columna, decimales);

-- Función ABS (Valor Absoluto)
SELECT ABS(columna);

-- para ver la fecha y hora NOW()
SELECT NOW() AS fecha_hora;

-- para ver solo la fecha CURRENT_DATE
SELECT CURRENT_DATE AS fecha;

-- Para extraer una fecha en particular YEAR O MONTH O DAY
SELECT EXTRACT(YEAR FROM fecha_alta) FROM productos;

--Función COUNT: Cuenta el número de ocurrencias (filas)
SELECT COUNT(empleado_id) AS total_empleados FROM empleados;

-- Funcion suma (SUM)
SELECT SUM(precio) FROM productos;

-- Calcular promedio (AVG)
SELECT AVG(precio) from productos;

--- Determinar el max o min value
SELECT MAX(precio) from productos;
SELECT MIN(precio) from productos;

-- Sumar datos agrupados usamos GROUP BY
SELECT SUM(monto_total), empleado_id FROM pedidos GROUP BY empleado_id;
-- lo que quiero sumar, lo que define el grupo  FROM tabla  GROUP BY lo que define el grupo

-- Filtrar datos con HAVING
SELECT  empleado_id, SUM(monto_total)  -- Elijo las columnas
FROM pedidos                           -- De que tabla
GROUP BY empleado_id                   -- lo que define el grupo
HAVING SUM(monto_total) < 300000;      -- HAVING + condición de filtrado

-- Mostrar una vez datos repetidos
SELECT DISTINCT cargo FROM empleados;

--Unir columnas de distintas tablas con columnas compartidas
SELECT * FROM productos INNER JOIN categorias ON productos.categoria_id = categorias.categoria_id;

-- para mostrar columnas en particular hay que renombrar antes:
SELECT productos.nombre AS nombre, categorias.nombre AS categoria FROM productos INNER JOIN categorias ON productos.categoria_id = categorias.categoria_id;

-- Búsqueda de datos huerfanos:
SELECT * FROM empleados LEFT JOIN pedidos ON pedidos.empleado_id = empleados.empleado_id WHERE pedidos.pedido_id IS NULL;
    --Supuesto dato huerfano LEFT JOIN ....

--Subconsulta
SELECT nombre, precio FROM productos WHERE precio > (SELECT AVG(precio) FROM productos);