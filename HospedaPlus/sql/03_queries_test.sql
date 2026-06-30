/*
===========================================
Proyecto: Hospeda+
Archivo : 03_queries_test.sql
Descripción: Consultas de prueba y reportes para validar la base de datos
===========================================
*/

-- ===========================================
-- CONSULTA 1: Listar todos los alojamientos activos y su tipo, ordenados por precio
-- ===========================================
SELECT 
    a.id_alojamiento,
    ta.nombre AS tipo_alojamiento,
    a.capacidad_maxima,
    a.precio_noche,
    a.wifi,
    a.desayuno,
    a.estacionamiento,
    a.aire_acondicionado,
    a.disponible
FROM Alojamiento a
JOIN TipoAlojamiento ta ON a.id_tipo = ta.id_tipo
WHERE a.activo = TRUE
ORDER BY a.precio_noche DESC;

-- ===========================================
-- CONSULTA 2: Reporte detallado de reservaciones con información del cliente y pago
-- ===========================================
SELECT 
    r.id_reservacion,
    c.nombre AS cliente,
    c.correo AS cliente_correo,
    c.pais AS cliente_pais,
    ta.nombre AS tipo_alojamiento,
    r.fecha_entrada,
    r.fecha_salida,
    r.noches,
    r.precio_total,
    er.nombre AS estado_reservacion,
    COALESCE(SUM(p.monto), 0) AS total_pagado,
    (r.precio_total - COALESCE(SUM(p.monto), 0)) AS saldo_pendiente
FROM Reservacion r
JOIN Cliente c ON r.id_cliente = c.id_cliente
JOIN Alojamiento a ON r.id_alojamiento = a.id_alojamiento
JOIN TipoAlojamiento ta ON a.id_tipo = ta.id_tipo
JOIN EstadoReservacion er ON r.id_estado = er.id_estado
LEFT JOIN Pago p ON r.id_reservacion = p.id_reservacion
GROUP BY r.id_reservacion, c.nombre, c.correo, c.pais, ta.nombre, r.fecha_entrada, r.fecha_salida, r.noches, r.precio_total, er.nombre
ORDER BY r.fecha_entrada ASC;

-- ===========================================
-- CONSULTA 3: Ingresos totales por método de pago
-- ===========================================
SELECT 
    mp.nombre AS metodo_pago,
    COUNT(p.id_pago) AS cantidad_transacciones,
    SUM(p.monto) AS ingresos_totales
FROM MetodoPago mp
LEFT JOIN Pago p ON mp.id_metodo = p.id_metodo
GROUP BY mp.id_metodo, mp.nombre
ORDER BY ingresos_totales DESC NULLS LAST;

-- ===========================================
-- CONSULTA 4: Ocupación e ingresos promedio de alojamientos por tipo
-- ===========================================
SELECT 
    ta.nombre AS tipo_alojamiento,
    COUNT(r.id_reservacion) AS total_reservas,
    AVG(r.noches) AS promedio_noches,
    SUM(r.precio_total) AS ingresos_totales
FROM TipoAlojamiento ta
LEFT JOIN Alojamiento a ON ta.id_tipo = a.id_tipo
LEFT JOIN Reservacion r ON a.id_alojamiento = r.id_alojamiento
GROUP BY ta.id_tipo, ta.nombre
ORDER BY total_reservas DESC;


-- ===========================================
-- PRUEBAS DE REGLAS DE NEGOCIO (CONTROLES DE INTEGRIDAD)
-- NOTA: Las siguientes sentencias deben fallar intencionalmente al ejecutarse.
-- Descomentar una por una para verificar las restricciones.
-- ===========================================

/*
-- PRUEBA A: Debería fallar por precio de noche <= 0 (CHECK chk_alojamiento_precio)
INSERT INTO Alojamiento (id_tipo, capacidad_maxima, precio_noche) VALUES (1, 2, -10.00);

-- PRUEBA B: Debería fallar por fecha_salida <= fecha_entrada (CHECK chk_reservacion_fechas)
INSERT INTO Reservacion (id_cliente, id_alojamiento, id_estado, fecha_entrada, fecha_salida, noches, numero_huespedes, precio_total)
VALUES (1, 1, 1, '2026-07-10', '2026-07-08', 2, 2, 240.00);

-- PRUEBA C: Debería fallar por cálculo de noches incorrecto (CHECK chk_reservacion_noches)
-- Las fechas definen 3 noches, pero se inserta noches = 5
INSERT INTO Reservacion (id_cliente, id_alojamiento, id_estado, fecha_entrada, fecha_salida, noches, numero_huespedes, precio_total)
VALUES (1, 1, 1, '2026-07-10', '2026-07-13', 5, 2, 360.00);

-- PRUEBA D: Debería fallar por correo duplicado en Clientes (Restricción UNIQUE)
INSERT INTO Cliente (nombre, correo) VALUES ('Otro Juan', 'juan.perez@email.com');

-- PRUEBA E: Debería fallar por monto del pago <= 0 (CHECK chk_pago_monto)
INSERT INTO Pago (id_reservacion, id_metodo, monto) VALUES (1, 1, -50.00);
*/
