-- Datos de ejemplo para sistema de control de turnos
-- Este script se ejecuta después de que Hibernate cree las tablas

-- Insertar servicios disponibles
INSERT INTO servicios (nombre, descripcion, duracion_minutos, activo) VALUES
('Consulta General', 'Consulta médica general', 30, 1),
('Consulta Especializada', 'Consulta con especialista', 45, 1),
('Análisis Clínicos', 'Toma de muestras para análisis', 15, 1),
('Radiografías', 'Estudios radiológicos', 20, 1),
('Vacunación', 'Aplicación de vacunas', 10, 1),
('Consulta Pediátrica', 'Consulta médica para niños', 30, 1),
('Consulta Cardiológica', 'Consulta cardiológica especializada', 45, 1),
('Consulta Dermatológica', 'Consulta dermatológica', 30, 1);

-- Insertar doctores/profesionales
INSERT INTO doctores (nombre, apellido, especialidad, numero_colegiado, activo) VALUES
('Juan Carlos', 'Pérez López', 'Medicina General', 'COL001', 1),
('María Elena', 'García Rodríguez', 'Pediatría', 'COL002', 1),
('Roberto', 'Martínez Silva', 'Cardiología', 'COL003', 1),
('Ana Patricia', 'Hernández Torres', 'Dermatología', 'COL004', 1),
('Luis Fernando', 'González Vega', 'Medicina General', 'COL005', 1),
('Carmen Rosa', 'López Morales', 'Pediatría', 'COL006', 1),
('Eduardo', 'Vargas Castro', 'Radiología', 'COL007', 1),
('Sofía', 'Delgado Ruiz', 'Enfermería', 'ENF001', 1);

-- Insertar pacientes
INSERT INTO pacientes (nombre, apellido, documento, telefono, email, fecha_nacimiento) VALUES
('Carlos Alberto', 'Méndez Jiménez', '12345678', '555-0001', 'carlos.mendez@email.com', '1985-03-15'),
('María José', 'Rodríguez Peña', '23456789', '555-0002', 'maria.rodriguez@email.com', '1990-07-22'),
('José Luis', 'Fernández Díaz', '34567890', '555-0003', 'jose.fernandez@email.com', '1978-11-08'),
('Ana Lucía', 'Morales Vega', '45678901', '555-0004', 'ana.morales@email.com', '1995-02-14'),
('Pedro Alejandro', 'Castillo Herrera', '56789012', '555-0005', 'pedro.castillo@email.com', '1982-09-30'),
('Laura Patricia', 'Navarro Soto', '67890123', '555-0006', 'laura.navarro@email.com', '1988-12-05'),
('Diego Fernando', 'Ruiz Medina', '78901234', '555-0007', 'diego.ruiz@email.com', '1992-04-18'),
('Valentina', 'Torres Aguilar', '89012345', '555-0008', 'valentina.torres@email.com', '2010-06-25'),
('Andrés Felipe', 'Vargas Mejía', '90123456', '555-0009', 'andres.vargas@email.com', '1987-01-12'),
('Isabella', 'Cruz Ramírez', '01234567', '555-0010', 'isabella.cruz@email.com', '2015-08-03');

-- Insertar tipos de turno
INSERT INTO tipos_turno (nombre, descripcion, color, activo) VALUES
('Urgente', 'Turnos de urgencia médica', '#FF0000', 1),
('Normal', 'Turnos de consulta regular', '#008000', 1),
('Control', 'Turnos de control y seguimiento', '#0000FF', 1),
('Primera Vez', 'Primer turno del paciente', '#FFA500', 1),
('Especializado', 'Turnos con especialistas', '#800080', 1);

-- Insertar horarios de atención
INSERT INTO horarios_atencion (doctor_id, dia_semana, hora_inicio, hora_fin, activo) VALUES
-- Dr. Juan Carlos Pérez (ID: 1, Lunes a Viernes)
(1, 'LUNES', '08:00:00', '12:00:00', 1),
(1, 'LUNES', '14:00:00', '18:00:00', 1),
(1, 'MARTES', '08:00:00', '12:00:00', 1),
(1, 'MARTES', '14:00:00', '18:00:00', 1),
(1, 'MIERCOLES', '08:00:00', '12:00:00', 1),
(1, 'JUEVES', '08:00:00', '12:00:00', 1),
(1, 'VIERNES', '08:00:00', '12:00:00', 1),

-- Dra. María Elena García (ID: 2, Lunes, Miércoles, Viernes)
(2, 'LUNES', '09:00:00', '13:00:00', 1),
(2, 'MIERCOLES', '09:00:00', '13:00:00', 1),
(2, 'MIERCOLES', '15:00:00', '18:00:00', 1),
(2, 'VIERNES', '09:00:00', '13:00:00', 1),

-- Dr. Roberto Martínez (ID: 3, Martes y Jueves)
(3, 'MARTES', '10:00:00', '14:00:00', 1),
(3, 'JUEVES', '10:00:00', '14:00:00', 1),
(3, 'JUEVES', '16:00:00', '19:00:00', 1),

-- Dra. Ana Patricia Hernández (ID: 4, Lunes a Miércoles)
(4, 'LUNES', '10:00:00', '14:00:00', 1),
(4, 'MARTES', '10:00:00', '14:00:00', 1),
(4, 'MIERCOLES', '10:00:00', '14:00:00', 1);

-- Insertar turnos de ejemplo (después de que existan los datos relacionados)
INSERT INTO turnos (paciente_id, doctor_id, servicio_id, fecha_turno, hora_turno, estado, observaciones) VALUES
(1, 1, 1, '2024-11-15', '09:00:00', 'PROGRAMADO', 'Primera consulta'),
(2, 2, 6, '2024-11-15', '09:30:00', 'PROGRAMADO', 'Control mensual'),
(3, 1, 1, '2024-11-15', '10:00:00', 'EN_CURSO', 'Paciente en consulta'),
(4, 3, 7, '2024-11-15', '10:30:00', 'PROGRAMADO', 'Control cardiológico'),
(5, 4, 8, '2024-11-15', '11:00:00', 'PROGRAMADO', 'Revisión dermatológica'),
(6, 1, 1, '2024-11-15', '14:00:00', 'COMPLETADO', 'Consulta finalizada'),
(7, 2, 6, '2024-11-15', '14:30:00', 'CANCELADO', 'Paciente no asistió'),
(8, 8, 5, '2024-11-15', '15:00:00', 'PROGRAMADO', 'Vacuna anual'),
(9, 7, 4, '2024-11-15', '15:30:00', 'PROGRAMADO', 'Radiografía de tórax'),
(10, 1, 1, '2024-11-16', '08:30:00', 'PROGRAMADO', 'Consulta de seguimiento');