--2. Clientes y sus Ciudades

--Escenario: Logística necesita saber en qué ciudad 
--está ubicado cada cliente para organizar las rutas de entrega.

---Tablas: Sales.Customers y Application.Cities.

--Join: INNER JOIN por DeliveryCityID.

select c.CustomerName,s.CityName
from Sales.Customers as c
inner join Application.Cities as s
on c.DeliveryCityID=s.CityID

---Cantidad de Cliente por Ciudad

select
s.CityName as [Name],
t.StateProvinceName ,
p.CountryName,
COUNT(*) as Cantidad
from Sales.Customers as c 
inner join [Application].[Cities] as s
on c.DeliveryCityID=s.CityID
inner join Application.StateProvinces as t
on t.StateProvinceID=s.StateProvinceID
inner join Application.Countries as p
on p.CountryID=t.CountryID
group by s.CityName,t.StateProvinceName,p.CountryName

--Tarea 3
--Ejercicio 1
--Proveedores y Categorías
--Escenario: Compras necesita un reporte de todos los proveedores clasificados por su tipo de categoría.
--    Tablas: Purchasing.Suppliers y Purchasing.SupplierCategories.
--    Join: INNER JOIN por SupplierCategoryID.

-- Ejercicio 1: Proveedores y Categorías
SELECT 
    s.SupplierID,
    s.SupplierName,
    sc.SupplierCategoryName AS Categoria
FROM Purchasing.Suppliers AS s
INNER JOIN Purchasing.SupplierCategories AS sc
    ON s.SupplierCategoryID = sc.SupplierCategoryID;

	--Ejercicio 2
--Pedidos y Vendedores
--Escenario: Se requiere saber qué empleado fue el responsable de generar cada pedido de venta.
--    Tablas: Sales.Orders y Application.People.
--    Join: INNER JOIN relacionando SalespersonPersonID con PersonID.
-- Ejercicio 2: Pedidos y Vendedores
SELECT 
    o.OrderID,
    o.OrderDate,
    p.FullName AS Vendedor
FROM Sales.Orders AS o
INNER JOIN Application.People AS p
    ON o.SalespersonPersonID = p.PersonID;

	---Ejercicio 3
--Productos y sus Unidades de Medida
--Escenario: Para el reporte de inventario, se necesita saber cómo se empaqueta cada producto (por ejemplo: "Each", "Box", "Pair").
--    Tablas: Warehouse.StockItems y Application.DeliveryMethods.
--    Join: INNER JOIN por UnitPackageID.

-- Ejercicio 3: Productos y sus Unidades de Medida
SELECT 
    s.StockItemID,
    s.StockItemName,
    p.PackageTypeName AS TipoEmpaque
FROM Warehouse.StockItems AS s
INNER JOIN Warehouse.PackageTypes AS p
    ON s.UnitPackageID = p.PackageTypeID;


	--Ejercicio 4
--El Reporte Geográfico de Ventas
--Escenario: El departamento de estrategia quiere saber no solo la ciudad, sino también a qué Estado/Provincia pertenecen los clientes que han realizado pedidos.
--    Tablas: 1.  Sales.Orders (El hecho: el pedido).
--    2.  Sales.Customers (El cliente que hizo el pedido).
--    3.  Application.Cities (La ciudad del cliente).
--    4.  Application.StateProvinces (El estado al que pertenece la ciudad).
--    El Reto: Conectar el pedido con la ubicación geográfica completa del cliente.

-- Ejercicio 4: Reporte Geográfico de Ventas
SELECT 
    o.OrderID,
    c.CustomerName,
    ci.CityName AS Ciudad,
    sp.StateProvinceName AS Estado_Provincia
FROM Sales.Orders AS o
INNER JOIN Sales.Customers AS c
    ON o.CustomerID = c.CustomerID
INNER JOIN Application.Cities AS ci
    ON c.DeliveryCityID = ci.CityID
INNER JOIN Application.StateProvinces AS sp
    ON ci.StateProvinceID = sp.StateProvinceID;