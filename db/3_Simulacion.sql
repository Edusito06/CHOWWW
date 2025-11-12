use TelitoRRHH;

-- =============================================================================
-- INSERTS AGRUPADOS POR TABLA
-- =============================================================================

-- EMPRESAS
INSERT IGNORE INTO Empresas (Empresaid, NombreEmpresa, Distritoid, email_contacto) VALUES
(1, 'TechNova Solutions', 4, 'null'),
(2, 'Innovate Dynamics', 3, 'null'),
(3, 'AndesLogistics', 1, 'null'),
(4, 'QuantumLeap Tech', 4, 'a20233576@pucp.edu.pe'),
(5, 'BioGenetics Corp', 2, 'null'),
(6, 'MarDigital Agency', 4, 'null'),
(7, 'Constructora Solida', 3, 'null'),
(8, 'Finanzas Seguras', 4, 'a20202132@pucp.edu.pe'),
(9, 'SaludTotal Center', 2, 'null'),
(10, 'Retail Gigante', 1, 'null');

-- INFORMACION DE CONTACTO
INSERT IGNORE INTO InformacionDeContacto (Informaciondecontactoid, CorreoContacto, TelefonoContacto, Linkedin, Github) VALUES
(1, 'contacto.kent@gmail.com', '987654321', 'https://linkedin.com/in/kentchan', 'https://github.com/kentchan'),
(2, 'sergio.contacto@gmail.com', '987654322', 'https://linkedin.com/in/sergioanderson', NULL),
(3, 'kent.lin.contacto@gmail.com', '987654323', 'https://linkedin.com/in/kentlin', NULL),
(4, 'pedro.contacto@gmail.com', '987654324', 'https://linkedin.com/in/pedrocastillo', 'https://github.com/pedrocastillo'),
(5, 'lucia.contacto@gmail.com', '987654325', 'https://linkedin.com/in/luciaflores', NULL),
(6, 'miguel.contacto@gmail.com', '987654326', 'https://linkedin.com/in/miguelramos', 'https://github.com/miguelramos'),
(7, 'valeria.contacto@gmail.com', '987654327', 'https://linkedin.com/in/valeriamendoza', NULL),
(8, 'david.contacto@gmail.com', '987654328', 'https://linkedin.com/in/davidperez', NULL),
(9, 'ricardo.contacto@gmail.com', '987654329', 'https://linkedin.com/in/ricardovargas', 'https://github.com/ricardovargas'),
(10, 'carlos.contacto@gmail.com', '987654330', 'https://linkedin.com/in/carlosmendoza', 'https://github.com/carlosmendoza'),
(11, 'sofia.torres@headhunter.com', '999000005', 'https://linkedin.com/in/sofiatorres', NULL);

-- USUARIOS
INSERT IGNORE INTO Usuarios (Usuarioid, Nombres, Apellidos, Genero, FechaNacimiento, Correo, Contrasena, Descripcion, Telefono, DNI, Distritoid, Rolid, Empresaid, Informaciondecontactoid, CuentaActivada) VALUES
(1, 'Kent', 'Lin', 'O', '1980-01-01', 'a20202132@pucp.edu.pe', sha2('admin123', 256), 'Administrador principal del sistema.', '999000001', '00000001', 1, 1, NULL, NULL, 1),
(2, 'Ana', 'Gómez', 'F', '1990-08-15', 'ana.gomez@technova.com', sha2('AnaGomez2024', 256), 'Gerente de RRHH en TechNova Solutions.', '999000002', '00000002', 10, 2, 1, NULL, 1),
(3, 'Roberto', 'Salas', 'M', '1985-04-20', 'roberto.salas@innovate.com', sha2('Roberto456', 256), 'Reclutador Senior en Innovate Dynamics.', '999000003', '00000003', 12, 2, 2, NULL, 1),
(4, 'Carlos', 'Ruiz', 'M', '1988-11-10', 'carlos.ruiz@headhunter.com', sha2('headhunter123', 256), 'Cazatalentos especializado en perfiles de tecnología.', '999000004', '00000004', 20, 3, NULL, NULL, 1),
(5, 'Sofia', 'Torres', 'F', '1992-09-05', 'sofia.torres@headhunter.com', sha2('headhunter456', 256), 'Headhunter para el sector financiero y contable.', '999000005', '00000005', 22, 3, NULL, 11, 1),
(6, 'Kent', 'Chan', 'M', '1995-02-25', 'kentjianbin1@gmail.com', sha2('postulante123', 256), 'Desarrolladora Full-Stack con 5 años de experiencia en Java y React.', '999000006', '00000006', 30, 4, 1, 1, 1),
(7, 'Sergio', 'Anderson', 'M', '1998-07-12', 'kentjianbin@gmail.com', sha2('postulante456', 256), 'Especialista en Marketing Digital y SEO/SEM.', '999000007', '00000007', 15, 4, 6, 2, 1),
(8, 'Admin', 'Maestro', 'M', '1993-03-18', 'admin@telitorrhh.com', sha2('postulante789', 256), 'Contadora Bilingüe con experiencia en auditoría.', '999000008', '00000008', 33, 4, 8, 3, 1),
(9, 'Javier', 'Soto', 'M', '2000-11-30', 'a20223291@pucp.edu.pe', sha2('postulante012', 256), 'Recién egresado de Ingeniería Civil buscando primera oportunidad laboral.', '999000009', '00000009', 5, 4, NULL, NULL, 1),
(10, 'Laura', 'Quispe', 'F', '1996-06-22', 'laura.quispe@email.com', sha2('postulante345', 256), 'Enfermera con 3 años de experiencia en cuidados intensivos.', '999000010', '00000010', 25, 4, 9, NULL, 1),
(11, 'Pedro', 'Castillo', 'M', '1994-05-10', 'pedro.castillo@email.com', sha2('postulante111', 256), 'Ingeniero de Datos con experiencia en ETL y Big Data.', '999000011', '00000011', 1, 4, 2, 4, 1),
(12, 'Lucia', 'Flores', 'F', '1997-01-20', 'lucia.flores@email.com', sha2('postulante222', 256), 'Diseñadora Gráfica especializada en branding y UI.', '999000012', '00000012', 2, 4, NULL, 5, 1),
(13, 'Miguel', 'Ramos', 'M', '1991-09-15', 'miguel.ramos@email.com', sha2('postulante333', 256), 'Arquitecto de Soluciones Cloud con certificación en Azure.', '999000013', '00000013', 3, 4, 4, 6, 1),
(14, 'Valeria', 'Mendoza', 'F', '1999-03-25', 'valeria.mendoza@email.com', sha2('postulante444', 256), 'Analista de Business Intelligence con conocimientos de Power BI y Tableau.', '999000014', '00000014', 4, 4, NULL, 7, 1),
(15, 'David', 'Perez', 'M', '1989-12-01', 'david.perez@email.com', sha2('postulante555', 256), 'Gerente de Proyectos con experiencia en metodologías ágiles.', '999000015', '00000015', 5, 4, 4, 8, 1),
(16, 'Gabriela', 'Chavez', 'F', '1996-08-08', 'gabriela.chavez@email.com', sha2('postulante666', 256), 'Especialista en Recursos Humanos con enfoque en reclutamiento TI.', '999000016', '00000016', 6, 4, NULL, NULL, 1),
(17, 'Ricardo', 'Vargas', 'M', '1993-07-14', 'ricardo.vargas@email.com', sha2('postulante777', 256), 'Desarrollador Movil con experiencia en iOS y Android (Kotlin).', '999000017', '00000017', 7, 4, 1, 9, 1),
(18, 'Fernanda', 'Diaz', 'F', '1998-02-18', 'fernanda.diaz@email.com', sha2('postulante888', 256), 'Abogada corporativa con experiencia en contratos y compliance.', '999000018', '00000018', 8, 4, 8, NULL, 1),
(19, 'Oscar', 'Morales', 'M', '1995-10-03', 'oscar.morales@email.com', sha2('postulante999', 256), 'Técnico en Redes y Telecomunicaciones con certificación CCNA.', '999000019', '00000019', 9, 4, NULL, NULL, 1),
(20, 'Daniela', 'Iglesias', 'F', '2001-04-12', 'daniela.iglesias@email.com', sha2('postulante000', 256), 'Estudiante de último año de Administración de Empresas.', '999000020', '00000020', 10, 4, NULL, NULL, 1),
(21, 'Jorge', 'Luna', 'M', '1990-04-25', 'jorge.luna@email.com', sha2('postulantej1', 256), 'Consultor SAP con 8 años de experiencia en implementaciones.', '999000021', '00000021', 11, 4, 8, NULL, 1),
(22, 'Camila', 'Ortiz', 'F', '1998-11-12', 'camila.ortiz@email.com', sha2('postulantec2', 256), 'Psicóloga organizacional con maestría en desarrollo de talento.', '999000022', '00000022', 12, 4, NULL, NULL, 1),
(23, 'Mateo', 'Guerra', 'M', '1992-01-30', 'mateo.guerra@email.com', sha2('postulantem3', 256), 'Ingeniero Mecánico con experiencia en diseño de maquinaria.', '999000023', '00000023', 13, 4, 7, NULL, 1),
(24, 'Isabella', 'Reyes', 'F', '2000-06-18', 'isabella.reyes@email.com', sha2('postulantei4', 256), 'Traductora certificada de inglés y francés.', '999000024', '00000024', 14, 4, NULL, NULL, 1),
(25, 'Nicolas', 'Vega', 'M', '1995-08-02', 'nicolas.vega@email.com', sha2('postulanten5', 256), 'Chef profesional con experiencia en cocina internacional.', '999000025', '00000025', 15, 4, NULL, NULL, 1),
(26, 'Valentina', 'Silva', 'F', '1997-07-07', 'valentina.silva@email.com', sha2('postulantev6', 256), 'Periodista de investigación con publicaciones en medios nacionales.', '999000026', '00000026', 16, 4, 6, NULL, 1),
(27, 'Sebastian', 'Paredes', 'M', '1994-03-19', 'sebastian.paredes@email.com', sha2('postulantes7', 256), 'Biólogo marino con experiencia en proyectos de conservación.', '999000027', '00000027', 17, 4, 5, NULL, 1),
(28, 'Renata', 'Flores', 'F', '1999-12-21', 'renata.flores@email.com', sha2('postulanter8', 256), 'Actriz de teatro y televisión.', '999000028', '00000028', 18, 4, NULL, NULL, 1),
(29, 'Emilio', 'Cabrera', 'M', '1991-02-11', 'emilio.cabrera@email.com', sha2('postulantee9', 256), 'Piloto comercial con 5000 horas de vuelo.', '999000029', '00000029', 19, 4, NULL, NULL, 1),
(30, 'Jimena', 'Acosta', 'F', '2002-10-09', 'jimena.acosta@email.com', sha2('postulantej0', 256), 'Estudiante de arquitectura en la UPC.', '999000030', '00000030', 20, 4, NULL, NULL, 1),
(31, 'Usuario', 'Bloqueado1', 'M', '1990-01-01', 'bloqueado1@email.com', sha2('Temp1234', 256), 'Usuario deshabilitado por mal comportamiento', '999000031', '00000031', 1, 4, NULL, NULL, 1),
(32, 'Usuario', 'Bloqueado2', 'F', '1991-02-02', 'bloqueado2@email.com', sha2('Temp1234', 256), 'Usuario deshabilitado por spam', '999000032', '00000032', 2, 4, NULL, NULL, 1),
(33, 'Carlos', 'Mendoza', 'M', '1992-03-15', 'carlos.mendoza@email.com', sha2('Carlos123', 256), 'Desarrollador Full Stack con experiencia en múltiples tecnologías', '999000033', '00000033', 3, 4, 1, 10, 1);

-- PUBLICACIONES (INCLUYENDO DUPLICADOS PARA LA MISMA EMPRESA)
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid, Fechapublicacion) VALUES
-- Publicaciones originales
(1, 'Desarrollador Backend Java Senior', 1, 2, 'Desarrollador Backend Java', 7000, 'PEN', '3+ años con Java y Spring Boot', 1, 34, NOW()),
(2, 'Desarrollador Frontend React', 1, 2, 'Desarrollador Frontend React', 6500, 'PEN', '3+ años con React y TypeScript', 1, 34, NOW()),
(3, 'Científico de Datos - Proyectos IA', 2, 3, 'Data Scientist', 8000, 'PEN', 'Experiencia con Python, Pandas y Scikit-learn', 1, 24, NOW()),
(4, 'Ingeniero DevOps - Infraestructura Cloud', 2, 3, 'DevOps Engineer', 9000, 'PEN', 'Experiencia con AWS, Docker y Kubernetes', 1, 24, NOW()),
(5, 'Jefe de Almacén - Gestión Logística', 3, 2, 'Jefe de Almacén', 4000, 'PEN', '5+ años en logística y gestión de inventarios', 1, 1, NOW()),
(6, 'Project Manager TI - Metodologías Ágiles', 4, 3, 'Project Manager (TI)', 10000, 'PEN', 'Certificación PMP y experiencia en proyectos de software', 1, 37, NOW()),
(7, 'Investigador en Biotecnología Molecular', 5, 2, 'Investigador en Biotecnología', 5500, 'PEN', 'Maestría en Biología Molecular o afines', 1, 11, NOW()),
(8, 'Especialista SEO/SEM - Campañas Digitales', 6, 3, 'Especialista SEO/SEM', 5000, 'PEN', 'Experiencia demostrable en campañas de Google Ads y SEO', 1, 42, NOW()),
(9, 'Community Manager - Redes Sociales', 6, 3, 'Community Manager', 3500, 'PEN', 'Excelente redacción y manejo de redes sociales', 1, 42, NOW()),
(10, 'Ingeniero Civil Residente - Obras de Edificación', 7, 2, 'Ingeniero Civil Residente', 8000, 'PEN', '5+ años de experiencia en obras de edificación, colegiado', 1, 21, NOW()),
(11, 'Analista de Riesgos Financieros - Sector Bancario', 8, 3, 'Analista de Riesgos Financieros', 7500, 'PEN', 'Experiencia en modelamiento de riesgos y regulación bancaria', 1, 34, NOW()),
(12, 'Contador General - Empresa Financiera', 8, 3, 'Contador General', 6000, 'PEN', 'CPC con 5+ años de experiencia en empresas del sector', 1, 34, NOW()),
(13, 'Médico General - Atención Primaria', 9, 2, 'Médico General', 9000, 'PEN', 'Médico cirujano titulado, colegiado y habilitado', 1, 13, NOW()),
(14, 'Enfermero(a) de UCI - Cuidados Intensivos', 9, 2, 'Enfermero(a) de UCI', 4500, 'PEN', 'Licenciado(a) en enfermería con especialidad en UCI', 1, 13, NOW()),
(15, 'Gerente de Tienda - Retail y Ventas', 10, 3, 'Gerente de Tienda', 5000, 'PEN', '3+ años de experiencia en gestión de tiendas retail', 1, 2, NOW()),
(16, 'Analista de QA - Testing y Control Calidad', 1, 2, 'Analista de QA', 5500, 'PEN', 'Experiencia en testing manual y automatizado', 1, 37, NOW()),
(17, 'Diseñador UX/UI Senior - Apps Móviles', 2, 3, 'Diseñador UX/UI Senior', 8500, 'PEN', 'Portafolio sólido en diseño de apps móviles y web', 1, 24, NOW()),
(18, 'Arquitecto de Software - Liderazgo Técnico', 4, 2, 'Arquitecto de Software', 15000, 'PEN', '10+ años de experiencia y liderazgo técnico', 1, 37, NOW()),
(19, 'Auditor Interno - Sector Financiero', 8, 3, 'Auditor Interno', 6500, 'PEN', 'Experiencia en auditoría interna en el sector financiero', 1, 34, NOW()),
(20, 'Jefe de Compras - Cadena de Suministro', 10, 2, 'Jefe de Compras', 7000, 'PEN', 'Experiencia en negociación con proveedores y cadena de suministro', 1, 2, NOW()),
(21, 'Asistente de Laboratorio - Análisis Clínicos', 5, 2, 'Asistente de Laboratorio', 3000, 'PEN', 'Técnico en laboratorio clínico o afines.', 1, 11, NOW()),
(22, 'Asistente Administrativo de Obra - Construcción', 7, 2, 'Asistente Administrativo de Obra', 3500, 'PEN', 'Experiencia en construcción y manejo de SAP.', 1, 21, NOW()),
(23, 'Desarrollador .NET - Aplicaciones Empresariales', 1, 3, 'Desarrollador .NET', 7000, 'PEN', '3+ años con C# y .NET Core', 1, 34, NOW()),
(24, 'Redactor Creativo - Contenido Publicitario', 6, 3, 'Redactor Creativo', 4000, 'PEN', 'Portafolio de redacción publicitaria.', 1, 42, NOW()),
(25, 'Recepcionista para Clínica - Atención al Paciente', 9, 2, 'Recepcionista para Clínica', 2500, 'PEN', 'Experiencia en atención al cliente en el sector salud.', 1, 13, NOW()),
(26, 'Operador de Montacargas - Certificación Vigente', 3, 2, 'Operador de Montacargas', 2800, 'PEN', 'Certificación vigente y 2+ años de experiencia.', 1, 1, NOW()),
(27, 'Cajero(a) de Fin de Semana - Atención al Cliente', 10, 3, 'Cajero(a) de Fin de Semana', 1200, 'PEN', 'Experiencia en caja y arqueo.', 1, 2, NOW()),
(28, 'Soporte Técnico Nivel 1 - Help Desk', 4, 2, 'Soporte Técnico Nivel 1', 3200, 'PEN', 'Conocimientos de hardware y software.', 1, 37, NOW()),
(29, 'Prevencionista de Riesgos - Seguridad Industrial', 7, 3, 'Prevencionista de Riesgos', 4500, 'PEN', 'Ingeniero de Higiene y Seguridad Industrial, colegiado.', 1, 21, NOW()),
(30, 'Químico Farmacéutico - Regencia Disponible', 5, 2, 'Químico Farmacéutico', 6000, 'PEN', 'Titulado, colegiado y con regencia disponible.', 1, 11, NOW()),

-- Publicaciones duplicadas para la misma empresa (para testing de detección de duplicados)
(31, 'Desarrollador Backend Java Senior', 1, 2, 'Desarrollador Backend Java', 7200, 'PEN', '3+ años con Java y Spring Boot', 1, 34, NOW() - INTERVAL 1 DAY),
(32, 'Desarrollador Frontend React', 1, 2, 'Desarrollador Frontend React', 6800, 'PEN', '3+ años con React y TypeScript', 1, 34, NOW() - INTERVAL 1 DAY),
(33, 'Analista de QA - Testing y Control Calidad', 1, 2, 'Analista de QA', 5800, 'PEN', 'Experiencia en testing manual y automatizado', 1, 37, NOW() - INTERVAL 2 DAY),
(34, 'Desarrollador .NET - Aplicaciones Empresariales', 1, 3, 'Desarrollador .NET', 7500, 'PEN', '3+ años con C# y .NET Core', 1, 34, NOW() - INTERVAL 2 DAY),

-- Más duplicados para otras empresas
(35, 'Científico de Datos - Proyectos IA', 2, 3, 'Data Scientist', 8200, 'PEN', 'Experiencia con Python, Pandas y Scikit-learn', 1, 24, NOW() - INTERVAL 1 DAY),
(36, 'Ingeniero DevOps - Infraestructura Cloud', 2, 3, 'DevOps Engineer', 9200, 'PEN', 'Experiencia con AWS, Docker y Kubernetes', 1, 24, NOW() - INTERVAL 1 DAY),
(37, 'Diseñador UX/UI Senior - Apps Móviles', 2, 3, 'Diseñador UX/UI Senior', 8800, 'PEN', 'Portafolio sólido en diseño de apps móviles y web', 1, 24, NOW() - INTERVAL 2 DAY),

-- Duplicados para empresa 8
(38, 'Analista de Riesgos Financieros - Sector Bancario', 8, 3, 'Analista de Riesgos Financieros', 7700, 'PEN', 'Experiencia en modelamiento de riesgos y regulación bancaria', 1, 34, NOW() - INTERVAL 1 DAY),
(39, 'Contador General - Empresa Financiera', 8, 3, 'Contador General', 6200, 'PEN', 'CPC con 5+ años de experiencia en empresas del sector', 1, 34, NOW() - INTERVAL 1 DAY),
(40, 'Auditor Interno - Sector Financiero', 8, 3, 'Auditor Interno', 6700, 'PEN', 'Experiencia en auditoría interna en el sector financiero', 1, 34, NOW() - INTERVAL 2 DAY);

-- EXPERIENCIA LABORAL
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, empresa_trabajo, FechaInicio, FechaFin, Descripcion) VALUES 
-- Experiencia de Kent Chan (ID 6)
(6, 'Desarrollador Junior', 'AndesLogistics', '2020-01-15', '2022-01-14', 'Mantenimiento de aplicaciones web con PHP.'), 
(6, 'Desarrollador Full-Stack', 'TechNova Solutions', '2022-01-15', '2024-01-14', 'Desarrollo de APIs REST con Spring Boot y frontend con React.'),
-- Experiencia de Sergio Anderson (ID 7)
(7, 'Asistente de Marketing', 'MarDigital Agency', '2021-02-01', '2023-01-31', 'Apoyo en campañas de redes sociales y análisis de métricas.'),
-- Experiencia de Admin Maestro (ID 8)
(8, 'Auditor Junior', 'Finanzas Seguras', '2018-08-01', '2021-07-31', 'Auditoría financiera para clientes del sector bancario.'),
-- Experiencia de Pedro Castillo (ID 11)
(11, 'Analista de Datos', 'Innovate Dynamics', '2019-06-01', '2021-05-31', 'Creación de dashboards y reportes en Tableau.'),
-- Experiencia de Jorge Luna (ID 21)
(21, 'Consultor SAP SD', 'Finanzas Seguras', '2017-02-01', '2023-01-31', 'Implementación del módulo de Ventas y Distribución.'),
-- Experiencia de Sofia Torres (ID 5)
(5, 'Consultora de RRHH Junior', 'Finanzas Seguras', '2015-03-01', '2017-06-30', 'Apoyo en procesos de selección de personal para posiciones administrativas y contables.'),
(5, 'Headhunter Senior', 'Finanzas Seguras', '2017-07-01', '2020-12-31', 'Especialización en reclutamiento de perfiles financieros y contables de nivel gerencial.'),
(5, 'Headhunter Especializada - Freelance', 'Consultoría Independiente', '2021-01-01', NULL, 'Consultora independiente especializada en búsqueda ejecutiva para el sector financiero.');

-- EDUCACION
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES 
(6, 'Universidad Nacional de Ingeniería', 'Ingeniería de Software', '2015-03-01', '2019-12-20'),
(7, 'Universidad de Lima', 'Comunicaciones', '2016-03-01', '2020-12-15'),
(8, 'Universidad del Pacífico', 'Contabilidad', '2013-03-01', '2018-07-15'),
(9, 'Pontificia Universidad Católica del Perú', 'Ingeniería Civil', '2018-03-01', '2023-12-20'),
(11, 'Universidad Nacional Mayor de San Marcos', 'Estadística', '2014-03-01', '2018-12-20'),
(12, 'Toulouse Lautrec', 'Diseño Gráfico', '2018-03-01', '2021-12-15'),
(21, 'Universidad de Piura', 'Ingeniería Industrial', '2010-03-01', '2015-12-15'),
(5, 'Universidad de Lima', 'Administración', '2010-03-01', '2014-12-15'),
(5, 'Universidad de Lima', 'Diplomado en Gestión de Talento', '2015-01-10', '2015-07-20'),
(5, 'ESAN', 'Maestría en Recursos Humanos', '2018-04-01', '2018-11-30'),
(5, 'LinkedIn Learning', 'Certificación en Reclutamiento Digital', '2020-06-01', '2020-06-15');

-- HABILIDADES
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES 
(6, 'Java', 'Técnica'), (6, 'React', 'Técnica'), (6, 'Spring Boot', 'Técnica'), (6, 'Comunicación', 'Blanda'),
(7, 'SEO', 'Técnica'), (7, 'Google Analytics', 'Técnica'), (7, 'Creatividad', 'Blanda'),
(8, 'NIIF', 'Técnica'), (8, 'Análisis Financiero', 'Técnica'), (8, 'Atención al Detalle', 'Blanda'),
(9, 'AutoCAD', 'Técnica'), (9, 'MS Project', 'Técnica'), (9, 'Resolución de Problemas', 'Blanda'),
(11, 'Python', 'Técnica'), (11, 'SQL', 'Técnica'), (11, 'Trabajo en Equipo', 'Blanda'),
(12, 'Adobe Illustrator', 'Técnica'), (12, 'Figma', 'Técnica'), (12, 'Comunicación Visual', 'Blanda'),
(21, 'SAP', 'Técnica'), (21, 'Gestión de Proyectos', 'Blanda'),
(5, 'Executive Search', 'Técnica'), (5, 'Headhunting', 'Técnica'), (5, 'Entrevistas por Competencias', 'Técnica'),
(5, 'Evaluación de Talento', 'Técnica'), (5, 'LinkedIn Recruiter', 'Técnica'), (5, 'Negociación Salarial', 'Técnica'),
(5, 'Mapeo de Mercado', 'Técnica'), (5, 'Employer Branding', 'Técnica'), (5, 'ATS (Applicant Tracking Systems)', 'Técnica'),
(5, 'Cold Calling', 'Técnica'), (5, 'Networking Profesional', 'Blanda'), (5, 'Assessment Center', 'Técnica');

-- IDIOMAS
INSERT IGNORE INTO Idiomas (Usuarioid, Idioma, Nivel, Porcentaje) VALUES 
(6, 'Inglés', 'Avanzado', 90), (6, 'Portugués', 'Básico', 30),
(7, 'Inglés', 'Intermedio', 60), (7, 'Español', 'Nativo', 100),
(8, 'Inglés', 'Avanzado', 85), (8, 'Francés', 'Intermedio', 55),
(9, 'Inglés', 'Intermedio', 60), (9, 'Español', 'Nativo', 100),
(11, 'Inglés', 'Intermedio', 65), (11, 'Español', 'Nativo', 100),
(5, 'Español', 'Nativo', 100), (5, 'Inglés', 'Avanzado', 90), (5, 'Portugués', 'Intermedio', 70);

-- CERTIFICACIONES
INSERT IGNORE INTO Certificaciones (Usuarioid, NombreCertificacion, NombreInstitucion, FechaObtencion) VALUES 
(6, 'Oracle Certified Professional, Java SE 8', 'Oracle', '2021-06-15'),
(8, 'Certified Public Accountant (CPA)', 'AICPA', '2022-03-20'),
(5, 'Certified Professional in Talent Development (CPTD)', 'ATD (Association for Talent Development)', '2019-05-20'),
(5, 'LinkedIn Certified Professional - Recruiter', 'LinkedIn', '2020-06-15'),
(5, 'DISC Certified Practitioner', 'Wiley', '2021-03-10'),
(5, 'Certified Executive Search Professional', 'AESC (Association of Executive Search and Leadership Consultants)', '2022-09-05');

-- PROYECTOS DESTACADOS
INSERT IGNORE INTO ProyectosDestacados (Usuarioid, TituloProyecto, DescripcionProyecto, EnlaceProyecto, Etiquetas) VALUES 
(6, 'Plataforma E-commerce B2B', 'Lideré el desarrollo de una plataforma de comercio electrónico para clientes corporativos.', 'https://github.com/marialopez/ecommerce', 'Java, React, Spring Boot, Microservicios'),
(5, 'Búsqueda CFO - Banco Internacional', 'Proceso de headhunting para posición de Chief Financial Officer en banco extranjero estableciéndose en Perú.', NULL, 'Headhunting, Executive Search, Finanzas'),
(5, 'Programa de Talent Acquisition - Startup Fintech', 'Diseño e implementación de estrategia completa de atracción de talento para startup fintech en crecimiento.', NULL, 'Talent Acquisition, Reclutamiento, Fintech'),
(5, 'Mapeo de Mercado - Sector Seguros', 'Investigación exhaustiva del mercado de talento en el sector de seguros para cliente corporativo.', NULL, 'Mapeo de Talento, Investigación de Mercado, Seguros');

-- POSTULACIONES
INSERT IGNORE INTO Postulaciones (Usuarioid, Publicacionesid, Estado, FechaPostulacion) VALUES
(6, 1, 'En revisión', NOW()), (6, 2, 'Recibida', NOW()), (6, 17, 'Recibida', NOW()),
(7, 8, 'Aceptada', NOW()), (7, 9, 'Rechazada', NOW()),
(8, 11, 'En revisión', NOW()), (8, 12, 'En revisión', NOW()), (8, 19, 'Aceptada', NOW()),
(9, 10, 'Recibida', NOW()),
(10, 14, 'Aceptada', NOW()),
(11, 3, 'Recibida', NOW()),
(12, 17, 'Recibida', NOW()),
(13, 18, 'En revisión', NOW()),
(14, 11, 'Recibida', NOW()),
(15, 6, 'Aceptada', NOW()),
(16, 2, 'Recibida', NOW()),
(17, 1, 'Rechazada', NOW()),
(18, 12, 'Recibida', NOW()),
(19, 4, 'En revisión', NOW()),
(20, 15, 'Recibida', NOW()),
(21, 23, 'En revisión', NOW()),
(22, 16, 'Recibida', NOW()),
(23, 10, 'Recibida', NOW()),
(24, 24, 'Recibida', NOW()),
(25, 5, 'Recibida', NOW()),
(26, 9, 'Recibida', NOW()),
(27, 7, 'Recibida', NOW()),
(28, 17, 'Recibida', NOW()),
(29, 4, 'Recibida', NOW()),
(30, 25, 'Recibida', NOW()),
(18, 1, 'Recibida', NOW() - INTERVAL 1 DAY),
(19, 2, 'En revisión', NOW() - INTERVAL 2 DAY),
(20, 3, 'Aceptada', NOW() - INTERVAL 3 DAY),
(21, 4, 'Rechazada', NOW() - INTERVAL 4 DAY),
(22, 5, 'Recibida', NOW() - INTERVAL 1 DAY),
(23, 6, 'En revisión', NOW() - INTERVAL 2 DAY),
(24, 7, 'Aceptada', NOW() - INTERVAL 3 DAY),
(25, 8, 'Rechazada', NOW() - INTERVAL 4 DAY);

-- ENTREVISTAS
INSERT IGNORE INTO Entrevistas (PostulacionID, Usuarioid, Nombre, FechaInicio, FechaFin, Lugar, Tipo) VALUES
(4, 7, 'Entrevista Marketing', '2025-09-20 10:00:00', '2025-09-20 11:00:00', 'Oficinas MarDigital', 'Presencial'),
(8, 8, 'Entrevista Auditoría', '2025-09-22 14:00:00', '2025-09-22 15:00:00', 'Enlace de Google Meet', 'Virtual'),
(10, 10, 'Entrevista Enfermería', '2025-09-25 09:00:00', '2025-09-25 10:00:00', 'Hospital SaludTotal', 'Presencial');

INSERT IGNORE INTO Entrevistas (Usuarioid, Nombre, FechaInicio, FechaFin, Lugar, Tipo) VALUES
(4, 'Entrevista Marketing', '2025-09-20 12:00:00', '2025-09-20 13:00:00', 'Oficinas MarDigital', 'Presencial'),
(4, 'Entrevista Auditoría', '2025-09-22 13:00:00', '2025-09-22 13:30:00', 'Enlace de Google Meet', 'Virtual'),
(4, 'Entrevista Enfermería', '2025-09-25 13:00:00', '2025-09-25 14:30:00', 'Hospital SaludTotal', 'Presencial');

-- SHORTLISTS
INSERT IGNORE INTO Shortlists (idShortlists, nombreLista, Empresaid, Usuarioid) VALUES
(1, 'Talento Java Q4 2025', 1, 4),
(2, 'Expertos en Finanzas', 8, 5);

-- CANDIDATOS SHORTLIST
INSERT IGNORE INTO CandidatosShortlist (Usuarioid, notas, Shortlists_idShortlists) VALUES
(6, 'Candidata con fuerte experiencia en Java y React.', 1),
(8, 'Contadora bilingüe con certificación CPA.', 2);

-- RECOMENDACIONES
INSERT IGNORE INTO Recomendaciones (ShortlistID, RRHH_Usuarioid, HeadHunter_Usuarioid) VALUES
(1, 2, 4),
(2, 3, 5);

-- SOLICITUDES
INSERT IGNORE INTO Solicitudes (Estado, TiempoparaCubrir, Empresaid, Usuarioid, Publicacionesid) VALUES
('PENDIENTE', 30, 1, 4, 1),
('EN PROCESO', 60, 2, 4, 3),
('PENDIENTE', 45, 2, 4, 4),
('COMPLETADA', 90, 4, 4, 6),
('PENDIENTE', 60, 4, 4, 18);

INSERT IGNORE INTO Solicitudes (Estado, TiempoparaCubrir, Empresaid, Publicacionesid) VALUES
('PENDIENTE', 30, 1, 5),
('PENDIENTE', 60, 2, 2),
('PENDIENTE', 45, 2, 4),
('PENDIENTE', 90, 4, 6),
('PENDIENTE', 60, 4, 18);

-- INCIDENCIAS
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadorID, Tipo, PublicacionAfectadaID, Descripcion, EstadoIncidencia, AdminResolutorID, Resolucion, FechaResolucion) VALUES 
('INC0000001', 7, 'Información Falsa', 9, 'La descripción del puesto no coincide con las tareas reales.', 'Resuelta', 1, 'Se contactó a la empresa', '2025-10-10 10:00:00'),                                                            
('INC0000002', 8, 'Salario Engañoso', 11, 'El salario ofrecido es menor al publicado.', 'En Proceso', NULL, NULL, NULL),
('INC0000003', 15, 'Proceso Injusto', 6, 'El proceso de selección parece estar sesgado.', 'Abierta', NULL, NULL, NULL),
('INC0000004', 22, 'Publicación Duplicada', 16, 'Esta oferta de trabajo ya ha sido publicada anteriormente.', 'Resuelta', 1, 'Se eliminó la publicación duplicada', '2025-10-11 11:00:00'),                    
('INC0000005', 11, 'Empresa Inexistente', 25, 'La empresa no parece ser real.', 'En Proceso', NULL, NULL, NULL),
('INC0000006', 6, 'Otro', 3, 'El reclutador no se presentó a la entrevista.', 'Abierta', NULL, NULL, NULL),     
('INC0000007', 12, 'Información Falsa', 2, 'Los requisitos son exagerados para el puesto.', 'Abierta', NULL, NULL, NULL),   
('INC0000008', 20, 'Salario Engañoso', 15, 'No se especifica el tipo de contrato.', 'En Proceso', NULL, NULL, NULL),
('INC0000009', 18, 'Proceso Injusto', 12, 'No hubo feedback después de la entrevista.', 'Abierta', NULL, NULL, NULL),
('INC0000010', 25, 'Otro', 5, 'La ubicación de la oficina es incorrecta.', 'Resuelta', 1, 'Se corrigió la ubicación', '2025-10-11 12:00:00');

-- =============================================================================
-- ACTUALIZACIONES
-- =============================================================================

-- Actualizar usuarios para que tengan actividad reciente
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 5 MINUTE WHERE Usuarioid IN (2, 3, 4, 5, 6, 7);
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 10 MINUTE WHERE Usuarioid IN (8, 9, 10, 11, 12);
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 15 MINUTE WHERE Usuarioid IN (13, 14, 15, 16, 17);

-- Actualizar usuarios bloqueados
UPDATE Usuarios SET Deshabilitado = 1 WHERE Usuarioid IN (31, 32);