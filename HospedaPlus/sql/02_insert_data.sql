/*
===========================================
Proyecto: Hospeda+
Archivo : 02_insert_data.sql
Descripción: Inserción de datos semilla que cumplen con los requisitos de entrega:
             - Al menos 5 alojamientos de diferentes tipos (tenemos 6 de 4 tipos)
             - Al menos 5 clientes de diferentes países (tenemos 6 de 6 países)
             - Al menos 8 reservaciones con diferentes estados (tenemos 9)
             - Al menos 10 pagos distribuidos entre reservaciones (tenemos 11)
===========================================
*/

BEGIN;

-- ===========================================
-- 1. INSERCIÓN EN TABLAS MAESTRAS (SIN DEPENDENCIAS)
-- ===========================================

-- Tipos de Alojamiento
INSERT INTO TipoAlojamiento (nombre) VALUES
('Habitación de Hotel'),
('Cabaña'),
('Apartamento'),
('Hostal');

-- Estados de Reservación
INSERT INTO EstadoReservacion (nombre) VALUES
('Pendiente'),
('Confirmada'),
('Completada'),
('Cancelada');

-- Métodos de Pago
INSERT INTO MetodoPago (nombre) VALUES
('Tarjeta de Crédito/Débito'),
('Efectivo'),
('Transferencia Bancaria'),
('PayPal');

-- Clientes (6 clientes de 6 diferentes países)
INSERT INTO Cliente (nombre, correo, pais, fecha_registro, activo) VALUES
('Juan Pérez', 'juan.perez@email.com', 'El Salvador', '2026-01-10', TRUE),
('María Rodríguez', 'maria.rod@email.com', 'Guatemala', '2026-02-15', TRUE),
('Carlos Mendoza', 'carlos.m@email.com', 'Honduras', '2026-03-20', TRUE),
('Ana Gómez', 'ana.gomez@email.com', 'Costa Rica', '2026-04-05', TRUE),
('Sofía Martínez', 'sofia.mtz@email.com', 'México', '2026-05-12', TRUE),
('David Wilson', 'david.wilson@email.com', 'Estados Unidos', '2026-05-20', TRUE);

-- ===========================================
-- 2. INSERCIÓN EN TABLAS CON DEPENDENCIAS
-- ===========================================

-- Alojamientos (6 alojamientos de 4 diferentes tipos)
INSERT INTO Alojamiento (id_tipo, capacidad_maxima, precio_noche, wifi, desayuno, estacionamiento, aire_acondicionado, disponible, activo) VALUES
(1, 2, 120.00, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),    -- Habitación Suite en Hotel (Alojamiento 1)
(1, 4, 180.00, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),    -- Habitación Familiar en Hotel (Alojamiento 2)
(2, 6, 150.00, TRUE, FALSE, TRUE, FALSE, TRUE, TRUE),  -- Cabaña de Montaña (Alojamiento 3)
(3, 4, 95.00, TRUE, FALSE, FALSE, TRUE, TRUE, TRUE),   -- Apartamento Céntrico (Alojamiento 4)
(4, 1, 20.00, TRUE, FALSE, FALSE, FALSE, TRUE, TRUE),  -- Cama en Habitación Compartida (Alojamiento 5)
(2, 2, 80.00, FALSE, FALSE, TRUE, FALSE, FALSE, TRUE); -- Cabaña Rústica no disponible (Alojamiento 6)

-- Reservaciones (9 reservaciones distribuidas en diferentes estados)
INSERT INTO Reservacion (id_cliente, id_alojamiento, id_estado, fecha_entrada, fecha_salida, noches, numero_huespedes, precio_total) VALUES
-- R1: Juan reserva Cabaña (Alojamiento 3) por 4 noches. Total: 4 * 150.00 = 600.00. Confirmada.
(1, 3, 2, '2026-07-01', '2026-07-05', 4, 3, 600.00),

-- R2: María reserva Suite (Alojamiento 1) por 2 noches. Total: 2 * 120.00 = 240.00. Completada.
(2, 1, 3, '2026-06-20', '2026-06-22', 2, 2, 240.00),

-- R3: Carlos reserva Cabaña (Alojamiento 3) por 4 noches. Total: 4 * 150.00 = 600.00. Pendiente.
(3, 3, 1, '2026-08-01', '2026-08-05', 4, 4, 600.00),

-- R4: Ana reserva Apartamento (Alojamiento 4) por 1 noche. Total: 1 * 95.00 = 95.00. Cancelada.
(4, 4, 4, '2026-06-01', '2026-06-02', 1, 2, 95.00),

-- R5: Sofía reserva Suite (Alojamiento 1) por 3 noches. Total: 3 * 120.00 = 360.00. Confirmada.
(5, 1, 2, '2026-07-10', '2026-07-13', 3, 2, 360.00),

-- R6: Juan reserva Familiar (Alojamiento 2) por 3 noches. Total: 3 * 180.00 = 540.00. Completada.
(1, 2, 3, '2026-06-15', '2026-06-18', 3, 4, 540.00),

-- R7: María reserva Cabaña (Alojamiento 3) por 2 noches. Total: 2 * 150.00 = 300.00. Pendiente.
(2, 3, 1, '2026-08-10', '2026-08-12', 2, 5, 300.00),

-- R8: Carlos reserva Apartamento (Alojamiento 4) por 2 noches. Total: 2 * 95.00 = 190.00. Cancelada.
(3, 4, 4, '2026-06-05', '2026-06-07', 2, 1, 190.00),

-- R9: David reserva Hostal (Alojamiento 5) por 5 noches. Total: 5 * 20.00 = 100.00. Completada.
(6, 5, 3, '2026-06-25', '2026-06-30', 5, 1, 100.00);

-- Pagos (11 pagos distribuidos entre las reservaciones para cumplir con la rúbrica)
INSERT INTO Pago (id_reservacion, id_metodo, monto, fecha_pago) VALUES
-- R1 (Juan - Confirmada): Pagada en dos partes ($300 y $300)
(1, 1, 300.00, '2026-06-20'),
(1, 1, 300.00, '2026-06-25'),

-- R2 (María - Completada): Pagada en una sola parte ($240)
(2, 3, 240.00, '2026-06-20'),

-- R5 (Sofía - Confirmada): Pagada en dos partes ($180 y $180)
(5, 2, 180.00, '2026-07-01'),
(5, 2, 180.00, '2026-07-02'),

-- R6 (Juan - Completada): Pagada en una sola parte ($540)
(6, 1, 540.00, '2026-06-15'),

-- R9 (David - Completada): Pagada en dos partes ($50 y $50)
(9, 4, 50.00, '2026-06-25'),
(9, 4, 50.00, '2026-06-26'),

-- R3 (Carlos - Pendiente): Un abono parcial ($300)
(3, 3, 300.00, '2026-07-15'),

-- R7 (María - Pendiente): Dos abonos parciales ($150 y $150)
(7, 1, 150.00, '2026-08-01'),
(7, 3, 150.00, '2026-08-02');

COMMIT;
