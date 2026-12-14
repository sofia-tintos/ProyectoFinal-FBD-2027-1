-- Práctica 08: DML. Consultas (Básicas y Avanzadas)
-- Equipo: Sin Nombre

-- i. Juegos de ritmo y velocidad cuyo costo sea menor o igual a $30 MXN,
--    ordenados de menor a mayor costo y, a igual precio, por nombre.
SELECT IdJuego, Nombre, Tipo, Costo
FROM Juego
WHERE Tipo IN ('Ritmo', 'Velocidad')
  AND Costo <= 30
ORDER BY Costo ASC, Nombre ASC;

-- ii. Premios del rango de edad adulto que pertenecen a la categoría de premios medios.
SELECT Nombre,
       ValorAprox AS valor_monetario,
       PuntosNec AS puntos_requeridos
FROM Premio
WHERE RangoEdad = '18+ Adulto'
  AND Categoría = 'Medio';

-- iii. Máquinas que se encuentran en mantenimiento o fuera de servicio en las diferentes sucursales.
SELECT m.IdMáquina, s.IdSucursal, s.Nombre AS Sucursal, j.Nombre AS Juego, m.Estado
FROM Máquina AS m
JOIN Sucursal AS s ON s.IdSucursal = m.IdSucursal
JOIN Juego AS j ON j.IdJuego = m.IdJuego
WHERE m.Estado IN ('Mantenimiento', 'Fuera de servicio')
ORDER BY s.IdSucursal, m.IdMáquina;

-- iv. Inventario de premios de todas las sucursales, incluyendo las que todavía
--     no tienen premios registrados en su inventario.
SELECT s.IdSucursal, s.Nombre AS Sucursal, p.IdPremio, p.Nombre AS Premio, d.Cantidad
FROM Sucursal AS s
LEFT JOIN Disponer AS d ON d.IdSucursal = s.IdSucursal
LEFT JOIN Premio AS p ON p.IdPremio = d.IdPremio
ORDER BY s.IdSucursal DESC, p.IdPremio;

-- v. Cajeros y encargados de premios de todas las sucursales.
SELECT RFCCajero AS RFC, Nombre, ApellidoP, ApellidoM, Horario, 'Cajero' AS Puesto
FROM Cajero
UNION
SELECT RFCEncargado AS RFC, Nombre, ApellidoP, ApellidoM, Horario, 'Encargado de premios' AS Puesto
FROM EncargadoPremios
ORDER BY Puesto, RFC;

-- vi. Clientes que han realizado al menos una recarga y al menos un canje de premios.
SELECT c.IdCliente, c.Nombre, c.ApellidoP, c.ApellidoM
FROM Cliente AS c
WHERE c.IdCliente IN (SELECT t.IdCliente
                      FROM Tarjeta AS t
                      JOIN Recarga AS r ON r.IdTarjeta = t.IdTarjeta
                      INTERSECT
                      SELECT IdCliente
                      FROM Canje)
ORDER BY c.IdCliente;

-- vii. Clientes que nunca han realizado un canje.
SELECT IdCliente, Nombre, ApellidoP, ApellidoM
FROM Cliente
EXCEPT
SELECT c.IdCliente, c.Nombre, c.ApellidoP, c.ApellidoM
FROM Cliente AS c
JOIN Canje AS cj ON cj.IdCliente = c.IdCliente
ORDER BY IdCliente;

-- viii. Número de máquinas activas en cada sucursal.
SELECT s.IdSucursal, s.Nombre AS Sucursal, COUNT(m.IdMáquina) AS maquinas_activas
FROM Sucursal AS s
LEFT JOIN Máquina AS m ON m.IdSucursal = s.IdSucursal
                      AND m.Estado = 'Activo'
GROUP BY s.IdSucursal, s.Nombre
ORDER BY s.IdSucursal;

-- ix. Rendimiento de los jugadores en cada juego con al menos una partida registrada:
--     mínimo, máximo y promedio de puntos obtenidos, de mayor a menor promedio.
SELECT j.Nombre AS Juego, j.Tipo,
       MIN(p.PuntosGanados) AS puntos_minimos,
       MAX(p.PuntosGanados) AS puntos_maximos,
       ROUND(AVG(p.PuntosGanados), 2) AS puntos_promedio
FROM Partida AS p
JOIN Máquina AS m ON m.IdMáquina = p.IdMáquina
JOIN Juego AS j ON j.IdJuego = m.IdJuego
GROUP BY j.IdJuego, j.Nombre, j.Tipo
ORDER BY puntos_promedio DESC;

-- x. Dinero obtenido mediante las recargas realizadas durante noviembre de 2026.
SELECT SUM(Monto) AS total_recargas_noviembre_2026
FROM Recarga
WHERE Fecha BETWEEN '2026-11-01' AND '2026-11-30';

-- xi. Premios con mayor demanda: nombre, categoría y unidades canjeadas en todas las sucursales,
--     solo los que tienen al menos 10 unidades canjeadas, de mayor a menor.
SELECT p.IdPremio, p.Nombre, p.Categoría, COUNT(*) AS unidades_canjeadas
FROM Obtener AS o
JOIN Premio AS p ON p.IdPremio = o.IdPremio
GROUP BY p.IdPremio, p.Nombre, p.Categoría
HAVING COUNT(*) >= 10
ORDER BY unidades_canjeadas DESC;

-- xii. (*) Empleados cuyo salario es superior al salario promedio de todos los empleados de PuellaGame.
SELECT e.RFC, e.Nombre, e.ApellidoP, e.ApellidoM, e.Puesto, e.Salario
FROM (SELECT RFCCajero AS RFC, Nombre, ApellidoP, ApellidoM, Salario, 'Cajero' AS Puesto FROM Cajero
      UNION ALL
      SELECT RFCEncargado, Nombre, ApellidoP, ApellidoM, Salario, 'Encargado de premios' FROM EncargadoPremios
      UNION ALL
      SELECT RFCGerente, Nombre, ApellidoP, ApellidoM, Salario, 'Gerente' FROM Gerente
      UNION ALL
      SELECT RFCTécnico, Nombre, ApellidoP, ApellidoM, Salario, 'Técnico' FROM Técnico) AS e
WHERE e.Salario > (SELECT AVG(Salario)
                   FROM (SELECT Salario FROM Cajero
                         UNION ALL
                         SELECT Salario FROM EncargadoPremios
                         UNION ALL
                         SELECT Salario FROM Gerente
                         UNION ALL
                         SELECT Salario FROM Técnico) AS todos)
ORDER BY e.Salario DESC;

-- xiii. (*) Juegos que están en al menos una máquina activa, pero que nunca han registrado
--       una partida en ninguna de sus máquinas.
SELECT j.IdJuego, j.Nombre, j.Tipo
FROM Juego AS j
WHERE EXISTS (SELECT 1
              FROM Máquina AS m
              WHERE m.IdJuego = j.IdJuego
                AND m.Estado = 'Activo')
  AND NOT EXISTS (SELECT 1
                  FROM Partida AS p
                  JOIN Máquina AS m2 ON m2.IdMáquina = p.IdMáquina
                  WHERE m2.IdJuego = j.IdJuego)
ORDER BY j.IdJuego;
