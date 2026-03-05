Ejercicios:

Nivel I: Consultas Básicas y Filtrado (DQL)
--Proyección: Obtener el nombre y el correo electrónico de todos los clientes registrados.

--Filtrado Simple: Listar todos los productos que actualmente tienen un stock de 0.

--Operadores Lógicos: Mostrar los nombres y cargos de los empleados que tienen el cargo de 'Vendedor Junior' o 'Vendedora Senior'.

--Búsqueda de Patrones: Localizar todos los productos cuyo nombre contenga la palabra 'Monitor', sin importar si está en mayúsculas o minúsculas.

--Rangos: Listar todos los pedidos realizados durante el mes de febrero de 2024 (del 2024-02-01 al 2024-02-29) utilizando el operador BETWEEN.

--Ordenamiento y Límites: Mostrar los 5 productos más caros de la tienda, ordenados de mayor a menor precio.

Nivel II: Transformación y Agregación
--Funciones de Texto: Generar un listado de empleados donde se muestre su nombre y apellido unidos en una sola columna llamada "Nombre Completo".

--Funciones Numéricas: Mostrar el nombre de los productos y su precio redondeado a un solo decimal.

--Contabilidad: ¿Cuántos pedidos han sido marcados como pagados (TRUE) hasta la fecha?

--Estadística Descriptiva: Calcular el salario promedio de todos los empleados de la empresa.

--Agrupamiento: Obtener el monto total de ventas acumulado por cada empleado (usando su empleado_id).

--Filtrado de Grupos: Listar los IDs de los clientes que han realizado compras por un monto total acumulado superior a 1,000,000.

Nivel III: Relaciones (JOINS) y Subconsultas
--Inner Join: Listar el nombre de cada producto junto con el nombre de su categoría correspondiente.

--Triple Join: Mostrar un reporte de pedidos que incluya: el ID del pedido, el nombre del cliente y el nombre del empleado que realizó la venta.

--Left Join: Identificar a los empleados que no han gestionado ningún pedido aún (buscando valores NULL en la relación).

--Subconsulta Escalar: Encontrar todos los productos cuyo precio sea superior al precio promedio de todos los productos de la tienda.

--Subconsulta IN: Mostrar los nombres de los clientes que han comprado productos de la categoría 'Laptops' (ID 1).

Nivel IV: Modificación de Datos y Estructuras (DML/DDL)
Actualización: Incrementar en un 10% el salario de todos los empleados que ocupan el cargo de 'Soporte Técnico Senior'.

Gestión de Stock y Descontinuación: Realizar una transacción (BEGIN/COMMIT) para el producto 'Dell XPS 13' (ID 2) donde se marque en_stock = FALSE y se deje el stock en 0.

Vistas: Crear una vista llamada vista_stock_critico que muestre el nombre y el stock de los productos que tienen menos de 5 unidades disponibles.
