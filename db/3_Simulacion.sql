SET FOREIGN_KEY_CHECKS = 0;
USE TelitoRRHH;

-- Empresas 
INSERT IGNORE INTO Empresas (Empresaid, FotodeEmpresa, NombreEmpresa, Distritoid,email_contacto)
VALUES
(1, 0x89504E47, 'TechNova Solutions', 4,'null'),
(2, 0x89504E47, 'Innovate Dynamics', 3,'null'),
(3, 0x89504E47, 'AndesLogistics', 1,'null'),
(4, 0x89504E47, 'QuantumLeap Tech', 4,'null'),
(5, 0x89504E47, 'BioGenetics Corp', 2,'null'),
(6, 0x89504E47, 'MarDigital Agency', 4,'null'),
(7, 0x89504E47, 'Constructora Solida', 3,'null'),
(8, 0x89504E47, 'Finanzas Seguras', 4,'a20202132@pucp.edu.pe'),
(9, 0x89504E47, 'SaludTotal Center', 2,'null'),
(10, 0x89504E47, 'Retail Gigante', 1,'null');


-- Usuarios
INSERT IGNORE INTO Usuarios (Usuarioid, Nombres, Apellidos, Genero, FechaNacimiento, Correo, Contrasena, Descripcion, Telefono, DNI, Distritoid, Rolid)
VALUES
(1, 'Admin', 'Maestro', 'O', '1980-01-01', 'admin@telitorrhh.com', sha2('admin123', 256), 'Administrador principal del sistema.', '999000001', '00000001', 1, 1),
(2, 'Ana', 'Gómez', 'F', '1990-08-15', 'ana.gomez@technova.com', sha2('AnaGomez2024', 256), 'Gerente de RRHH en TechNova Solutions.', '999000002', '00000002', 10, 2),
(3, 'Roberto', 'Salas', 'M', '1985-04-20', 'roberto.salas@innovate.com', sha2('Roberto456', 256), 'Reclutador Senior en Innovate Dynamics.', '999000003', '00000003', 12, 2),
(4, 'Carlos', 'Ruiz', 'M', '1988-11-10', 'carlos.ruiz@headhunter.com', sha2('headhunter123', 256), 'Cazatalentos especializado en perfiles de tecnología.', '999000004', '00000004', 20, 3),
(5, 'Sofia', 'Torres', 'F', '1992-09-05', 'sofia.torres@headhunter.com', sha2('headhunter456', 256), 'Headhunter para el sector financiero y contable.', '999000005', '00000005', 22, 3),
(6, 'Kent', 'Chan', 'F', '1995-02-25', 'kentjianbin1@gmail.com', sha2('postulante123', 256), 'Desarrolladora Full-Stack con 5 años de experiencia en Java y React.', '999000006', '00000006', 30, 4),
(7, 'Sergio', 'Anderson', 'M', '1998-07-12', 'kentjianbin@gmail.com', sha2('postulante456', 256), 'Especialista en Marketing Digital y SEO/SEM.', '999000007', '00000007', 15, 4),
(8, 'Kent', 'Lin', 'M', '1993-03-18', 'a20202132@pucp.edu.pe', sha2('postulante789', 256), 'Contadora Bilingüe con experiencia en auditoría.', '999000008', '00000008', 33, 4),
(9, 'Javier', 'Soto', 'M', '2000-11-30', 'a20223291@pucp.edu.pe', sha2('postulante012', 256), 'Recién egresado de Ingeniería Civil buscando primera oportunidad laboral.', '999000009', '00000009', 5, 4),
(10, 'Laura', 'Quispe', 'F', '1996-06-22', 'laura.quispe@email.com', sha2('postulante345', 256), 'Enfermera con 3 años de experiencia en cuidados intensivos.', '999000010', '00000010', 25, 4);

-- Perfiles de Postulantes

-- Perfil de María López (ID 6)
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, Empresaid, FechaInicio, FechaFin, Descripcion) VALUES (6, 'Desarrollador Junior', 3, '2020-01-15', '2022-01-14', 'Mantenimiento de aplicaciones web con PHP.'), (6, 'Desarrollador Full-Stack', 1, '2022-01-15', '2024-01-14', 'Desarrollo de APIs REST con Spring Boot y frontend con React.');
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (6, 'Universidad Nacional de Ingeniería', 'Ingeniería de Software', '2015-03-01', '2019-12-20');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (6, 'Java', 'Técnica'), (6, 'React', 'Técnica'), (6, 'Spring Boot', 'Técnica'), (6, 'Comunicación', 'Blanda');
INSERT IGNORE INTO Idiomas (Usuarioid, Idioma, Nivel) VALUES (6, 'Inglés', 'Avanzado'), (6, 'Portugués', 'Básico');
INSERT IGNORE INTO Certificaciones (Usuarioid, NombreCertificacion, NombreInstitucion, FechaObtencion) VALUES (6, 'Oracle Certified Professional, Java SE 8', 'Oracle', '2021-06-15');
INSERT IGNORE INTO ProyectosDestacados (Usuarioid, Empresaid, TituloProyecto, DescripcionProyecto, EnlaceProyecto, Etiquetas) VALUES (6, 1, 'Plataforma E-commerce B2B', 'Lideré el desarrollo de una plataforma de comercio electrónico para clientes corporativos.', 'https://github.com/marialopez/ecommerce', 'Java, React, Spring Boot, Microservicios');

-- Perfil de Luis Martinez (ID 7)
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, Empresaid, FechaInicio, FechaFin, Descripcion) VALUES (7, 'Asistente de Marketing', 6, '2021-02-01', '2023-01-31', 'Apoyo en campañas de redes sociales y análisis de métricas.');
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (7, 'Universidad de Lima', 'Comunicaciones', '2016-03-01', '2020-12-15');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (7, 'SEO', 'Técnica'), (7, 'Google Analytics', 'Técnica'), (7, 'Creatividad', 'Blanda');
INSERT IGNORE INTO Idiomas (Usuarioid, Idioma, Nivel) VALUES (7, 'Inglés', 'Intermedio');

-- Perfil de Elena Rojas (ID 8)
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, Empresaid, FechaInicio, FechaFin, Descripcion) VALUES (8, 'Auditor Junior', 8, '2018-08-01', '2021-07-31', 'Auditoría financiera para clientes del sector bancario.');
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (8, 'Universidad del Pacífico', 'Contabilidad', '2013-03-01', '2018-07-15');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (8, 'NIIF', 'Técnica'), (8, 'Análisis Financiero', 'Técnica'), (8, 'Atención al Detalle', 'Blanda');
INSERT IGNORE INTO Idiomas (Usuarioid, Idioma, Nivel) VALUES (8, 'Inglés', 'Avanzado');
INSERT IGNORE INTO Certificaciones (Usuarioid, NombreCertificacion, NombreInstitucion, FechaObtencion) VALUES (8, 'Certified Public Accountant (CPA)', 'AICPA', '2022-03-20');

-- Perfil de Javier Soto (ID 9)
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (9, 'Pontificia Universidad Católica del Perú', 'Ingeniería Civil', '2018-03-01', '2023-12-20');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (9, 'AutoCAD', 'Técnica'), (9, 'MS Project', 'Técnica'), (9, 'Resolución de Problemas', 'Blanda');
INSERT IGNORE INTO Idiomas (Usuarioid, Idioma, Nivel) VALUES (9, 'Inglés', 'Intermedio');

-- Publicaciones de Trabajo CON TÍTULOS APROPIADOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid) VALUES
(1, 'Desarrollador Backend Java Senior', 1, 2, 0x0, 'Desarrollador Backend Java', 7000, 'PEN', '3+ años con Java y Spring Boot', 1, 34),
(2, 'Desarrollador Frontend React', 1, 2, 0x0, 'Desarrollador Frontend React', 6500, 'PEN', '3+ años con React y TypeScript', 1, 34),
(3, 'Científico de Datos - Proyectos IA', 2, 3, 0x0, 'Data Scientist', 8000, 'PEN', 'Experiencia con Python, Pandas y Scikit-learn', 1, 24),
(4, 'Ingeniero DevOps - Infraestructura Cloud', 2, 3, 0x0, 'DevOps Engineer', 9000, 'PEN', 'Experiencia con AWS, Docker y Kubernetes', 1, 24),
(5, 'Jefe de Almacén - Gestión Logística', 3, 2, 0x0, 'Jefe de Almacén', 4000, 'PEN', '5+ años en logística y gestión de inventarios', 1, 1),
(6, 'Project Manager TI - Metodologías Ágiles', 4, 3, 0x0, 'Project Manager (TI)', 10000, 'PEN', 'Certificación PMP y experiencia en proyectos de software', 1, 37),
(7, 'Investigador en Biotecnología Molecular', 5, 2, 0x0, 'Investigador en Biotecnología', 5500, 'PEN', 'Maestría en Biología Molecular o afines', 1, 11),
(8, 'Especialista SEO/SEM - Campañas Digitales', 6, 3, 0x0, 'Especialista SEO/SEM', 5000, 'PEN', 'Experiencia demostrable en campañas de Google Ads y SEO', 1, 42),
(9, 'Community Manager - Redes Sociales', 6, 3, 0x0, 'Community Manager', 3500, 'PEN', 'Excelente redacción y manejo de redes sociales', 1, 42),
(10, 'Ingeniero Civil Residente - Obras de Edificación', 7, 2, 0x0, 'Ingeniero Civil Residente', 8000, 'PEN', '5+ años de experiencia en obras de edificación, colegiado', 1, 21),
(11, 'Analista de Riesgos Financieros - Sector Bancario', 8, 3, 0x0, 'Analista de Riesgos Financieros', 7500, 'PEN', 'Experiencia en modelamiento de riesgos y regulación bancaria', 1, 34),
(12, 'Contador General - Empresa Financiera', 8, 3, 0x0, 'Contador General', 6000, 'PEN', 'CPC con 5+ años de experiencia en empresas del sector', 1, 34),
(13, 'Médico General - Atención Primaria', 9, 2, 0x0, 'Médico General', 9000, 'PEN', 'Médico cirujano titulado, colegiado y habilitado', 1, 13),
(14, 'Enfermero(a) de UCI - Cuidados Intensivos', 9, 2, 0x0, 'Enfermero(a) de UCI', 4500, 'PEN', 'Licenciado(a) en enfermería con especialidad en UCI', 1, 13),
(15, 'Gerente de Tienda - Retail y Ventas', 10, 3, 0x0, 'Gerente de Tienda', 5000, 'PEN', '3+ años de experiencia en gestión de tiendas retail', 1, 2),
(16, 'Analista de QA - Testing y Control Calidad', 1, 2, 0x0, 'Analista de QA', 5500, 'PEN', 'Experiencia en testing manual y automatizado', 1, 37),
(17, 'Diseñador UX/UI Senior - Apps Móviles', 2, 3, 0x0, 'Diseñador UX/UI Senior', 8500, 'PEN', 'Portafolio sólido en diseño de apps móviles y web', 1, 24),
(18, 'Arquitecto de Software - Liderazgo Técnico', 4, 2, 0x0, 'Arquitecto de Software', 15000, 'PEN', '10+ años de experiencia y liderazgo técnico', 1, 37),
(19, 'Auditor Interno - Sector Financiero', 8, 3, 0x0, 'Auditor Interno', 6500, 'PEN', 'Experiencia en auditoría interna en el sector financiero', 1, 34),
(20, 'Jefe de Compras - Cadena de Suministro', 10, 2, 0x0, 'Jefe de Compras', 7000, 'PEN', 'Experiencia en negociación con proveedores y cadena de suministro', 1, 2);

-- Postulaciones
INSERT IGNORE INTO Postulaciones (Usuarioid, Publicacionesid, Estado) VALUES
(6, 1, 'En revisión'), (6, 2, 'Recibida'), (6, 17, 'Recibida'),
(7, 8, 'Aceptada'), (7, 9, 'Rechazada'),
(8, 11, 'En revisión'), (8, 12, 'En revisión'), (8, 19, 'Aceptada'),
(9, 10, 'Recibida'),
(10, 14, 'Aceptada');

-- Entrevistas
INSERT IGNORE INTO Entrevistas (PostulacionID, Usuarioid, Nombre, FechaInicio, FechaFin, Lugar, Tipo) VALUES
(4, 7, 'Entrevista Marketing', '2025-09-20', '2025-09-20', 'Oficinas MarDigital', 'Presencial'),
(8, 8, 'Entrevista Auditoría', '2025-09-22', '2025-09-22', 'Enlace de Google Meet', 'Virtual'),
(10, 10, 'Entrevista Enfermería', '2025-09-25', '2025-09-25', 'Hospital SaludTotal', 'Presencial');

INSERT IGNORE INTO Entrevistas (Usuarioid, Nombre, FechaInicio, FechaFin, Lugar, Tipo) VALUES
(4, 'Entrevista Marketing', '2025-09-20 12:00:00', '2025-09-20 13:00:00', 'Oficinas MarDigital', 'Presencial'),
(4, 'Entrevista Auditoría', '2025-09-22 13:00:00', '2025-09-22 13:30:00', 'Enlace de Google Meet', 'Virtual'),
(4, 'Entrevista Enfermería', '2025-09-25 13:00:00', '2025-09-25 14:30:00', 'Hospital SaludTotal', 'Presencial');



-- Shortlists y Recomendaciones
INSERT IGNORE INTO Shortlists (idShortlists, nombreLista, Empresaid, Usuarioid) VALUES
(1, 'Talento Java Q4 2025', 1, 4),
(2, 'Expertos en Finanzas', 8, 5);

INSERT IGNORE INTO CandidatosShortlist (Usuarioid, notas, Shortlists_idShortlists) VALUES
(6, 'Candidata con fuerte experiencia en Java y React.', 1),
(8, 'Contadora bilingüe con certificación CPA.', 2);

INSERT IGNORE INTO Recomendaciones (ShortlistID, RRHH_Usuarioid, HeadHunter_Usuarioid) VALUES
(1, 2, 4),
(2, 3, 5);

-- Nuevos Usuarios (Postulantes)
INSERT IGNORE INTO Usuarios (Usuarioid, Nombres, Apellidos, Genero, FechaNacimiento, Correo, Contrasena, Descripcion, Telefono, DNI, Distritoid, Rolid)
VALUES
(11, 'Pedro', 'Castillo', 'M', '1994-05-10', 'pedro.castillo@email.com', sha2('postulante111', 256), 'Ingeniero de Datos con experiencia en ETL y Big Data.', '999000011', '00000011', 1, 4),
(12, 'Lucia', 'Flores', 'F', '1997-01-20', 'lucia.flores@email.com', sha2('postulante222', 256), 'Diseñadora Gráfica especializada en branding y UI.', '999000012', '00000012', 2, 4),
(13, 'Miguel', 'Ramos', 'M', '1991-09-15', 'miguel.ramos@email.com', sha2('postulante333', 256), 'Arquitecto de Soluciones Cloud con certificación en Azure.', '999000013', '00000013', 3, 4),
(14, 'Valeria', 'Mendoza', 'F', '1999-03-25', 'valeria.mendoza@email.com', sha2('postulante444', 256), 'Analista de Business Intelligence con conocimientos de Power BI y Tableau.', '999000014', '00000014', 4, 4),
(15, 'David', 'Perez', 'M', '1989-12-01', 'david.perez@email.com', sha2('postulante555', 256), 'Gerente de Proyectos con experiencia en metodologías ágiles.', '999000015', '00000015', 5, 4),
(16, 'Gabriela', 'Chavez', 'F', '1996-08-08', 'gabriela.chavez@email.com', sha2('postulante666', 256), 'Especialista en Recursos Humanos con enfoque en reclutamiento TI.', '999000016', '00000016', 6, 4),
(17, 'Ricardo', 'Vargas', 'M', '1993-07-14', 'ricardo.vargas@email.com', sha2('postulante777', 256), 'Desarrollador Movil con experiencia en iOS y Android (Kotlin).', '999000017', '00000017', 7, 4),
(18, 'Fernanda', 'Diaz', 'F', '1998-02-18', 'fernanda.diaz@email.com', sha2('postulante888', 256), 'Abogada corporativa con experiencia en contratos y compliance.', '999000018', '00000018', 8, 4),
(19, 'Oscar', 'Morales', 'M', '1995-10-03', 'oscar.morales@email.com', sha2('postulante999', 256), 'Técnico en Redes y Telecomunicaciones con certificación CCNA.', '999000019', '00000019', 9, 4),
(20, 'Daniela', 'Iglesias', 'F', '2001-04-12', 'daniela.iglesias@email.com', sha2('postulante000', 256), 'Estudiante de último año de Administración de Empresas.', '999000020', '00000020', 10, 4);

-- Nuevos Perfiles de Postulantes

-- Perfil de Pedro Castillo (ID 11)
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, Empresaid, FechaInicio, FechaFin, Descripcion) VALUES (11, 'Analista de Datos', 2, '2019-06-01', '2021-05-31', 'Creación de dashboards y reportes en Tableau.');
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (11, 'Universidad Nacional Mayor de San Marcos', 'Estadística', '2014-03-01', '2018-12-20');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (11, 'Python', 'Técnica'), (11, 'SQL', 'Técnica'), (11, 'Trabajo en Equipo', 'Blanda');

-- Perfil de Lucia Flores (ID 12)
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (12, 'Toulouse Lautrec', 'Diseño Gráfico', '2018-03-01', '2021-12-15');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (12, 'Adobe Illustrator', 'Técnica'), (12, 'Figma', 'Técnica'), (12, 'Comunicación Visual', 'Blanda');

-- Nuevas Publicaciones de Trabajo CON TÍTULOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid) VALUES
(21, 'Asistente de Laboratorio - Análisis Clínicos', 5, 2, 0x0, 'Asistente de Laboratorio', 3000, 'PEN', 'Técnico en laboratorio clínico o afines.', 1, 11),
(22, 'Asistente Administrativo de Obra - Construcción', 7, 2, 0x0, 'Asistente Administrativo de Obra', 3500, 'PEN', 'Experiencia en construcción y manejo de SAP.', 1, 21),
(23, 'Desarrollador .NET - Aplicaciones Empresariales', 1, 3, 0x0, 'Desarrollador .NET', 7000, 'PEN', '3+ años con C# y .NET Core', 1, 34),
(24, 'Redactor Creativo - Contenido Publicitario', 6, 3, 0x0, 'Redactor Creativo', 4000, 'PEN', 'Portafolio de redacción publicitaria.', 1, 42),
(25, 'Recepcionista para Clínica - Atención al Paciente', 9, 2, 0x0, 'Recepcionista para Clínica', 2500, 'PEN', 'Experiencia en atención al cliente en el sector salud.', 1, 13);

-- Nuevas Postulaciones
INSERT IGNORE INTO Postulaciones (Usuarioid, Publicacionesid, Estado) VALUES
(11, 3, 'Recibida'),
(12, 17, 'Recibida'),
(13, 18, 'En revisión'),
(14, 11, 'Recibida'),
(15, 6, 'Aceptada'),
(16, 2, 'Recibida'),
(17, 1, 'Rechazada'),
(18, 12, 'Recibida'),
(19, 4, 'En revisión'),
(20, 15, 'Recibida');

-- Nuevos Usuarios (Postulantes)
INSERT IGNORE INTO Usuarios (Usuarioid, Nombres, Apellidos, Genero, FechaNacimiento, Correo, Contrasena, Descripcion, Telefono, DNI, Distritoid, Rolid)
VALUES
(21, 'Jorge', 'Luna', 'M', '1990-04-25', 'jorge.luna@email.com', sha2('postulantej1', 256), 'Consultor SAP con 8 años de experiencia en implementaciones.', '999000021', '00000021', 11, 4),
(22, 'Camila', 'Ortiz', 'F', '1998-11-12', 'camila.ortiz@email.com', sha2('postulantec2', 256), 'Psicóloga organizacional con maestría en desarrollo de talento.', '999000022', '00000022', 12, 4),
(23, 'Mateo', 'Guerra', 'M', '1992-01-30', 'mateo.guerra@email.com', sha2('postulantem3', 256), 'Ingeniero Mecánico con experiencia en diseño de maquinaria.', '999000023', '00000023', 13, 4),
(24, 'Isabella', 'Reyes', 'F', '2000-06-18', 'isabella.reyes@email.com', sha2('postulantei4', 256), 'Traductora certificada de inglés y francés.', '999000024', '00000024', 14, 4),
(25, 'Nicolas', 'Vega', 'M', '1995-08-02', 'nicolas.vega@email.com', sha2('postulanten5', 256), 'Chef profesional con experiencia en cocina internacional.', '999000025', '00000025', 15, 4),
(26, 'Valentina', 'Silva', 'F', '1997-07-07', 'valentina.silva@email.com', sha2('postulantev6', 256), 'Periodista de investigación con publicaciones en medios nacionales.', '999000026', '00000026', 16, 4),
(27, 'Sebastian', 'Paredes', 'M', '1994-03-19', 'sebastian.paredes@email.com', sha2('postulantes7', 256), 'Biólogo marino con experiencia en proyectos de conservación.', '999000027', '00000027', 17, 4),
(28, 'Renata', 'Flores', 'F', '1999-12-21', 'renata.flores@email.com', sha2('postulanter8', 256), 'Actriz de teatro y televisión.', '999000028', '00000028', 18, 4),
(29, 'Emilio', 'Cabrera', 'M', '1991-02-11', 'emilio.cabrera@email.com', sha2('postulantee9', 256), 'Piloto comercial con 5000 horas de vuelo.', '999000029', '00000029', 19, 4),
(30, 'Jimena', 'Acosta', 'F', '2002-10-09', 'jimena.acosta@email.com', sha2('postulantej0', 256), 'Estudiante de arquitectura en la UPC.', '999000030', '00000030', 20, 4);

-- Nuevos Perfiles de Postulantes
-- Perfil de Jorge Luna (ID 21)
INSERT IGNORE INTO ExperienciaLaboral (Usuarioid, Puesto, Empresaid, FechaInicio, FechaFin, Descripcion) VALUES (21, 'Consultor SAP SD', 8, '2017-02-01', '2023-01-31', 'Implementación del módulo de Ventas y Distribución.');
INSERT IGNORE INTO Educacion (Usuarioid, Institucion, Titulo, FechaInicio, FechaFin) VALUES (21, 'Universidad de Piura', 'Ingeniería Industrial', '2010-03-01', '2015-12-15');
INSERT IGNORE INTO Habilidades (Usuarioid, Habilidadnombre, Tipo) VALUES (21, 'SAP', 'Técnica'), (21, 'Gestión de Proyectos', 'Blanda');

-- Más nuevas publicaciones CON TÍTULOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid) VALUES
(26, 'Operador de Montacargas - Certificación Vigente', 3, 2, 0x0, 'Operador de Montacargas', 2800, 'PEN', 'Certificación vigente y 2+ años de experiencia.', 1, 1),
(27, 'Cajero(a) de Fin de Semana - Atención al Cliente', 10, 3, 0x0, 'Cajero(a) de Fin de Semana', 1200, 'PEN', 'Experiencia en caja y arqueo.', 1, 2),
(28, 'Soporte Técnico Nivel 1 - Help Desk', 4, 2, 0x0, 'Soporte Técnico Nivel 1', 3200, 'PEN', 'Conocimientos de hardware y software.', 1, 37),
(29, 'Prevencionista de Riesgos - Seguridad Industrial', 7, 3, 0x0, 'Prevencionista de Riesgos', 4500, 'PEN', 'Ingeniero de Higiene y Seguridad Industrial, colegiado.', 1, 21),
(30, 'Químico Farmacéutico - Regencia Disponible', 5, 2, 0x0, 'Químico Farmacéutico', 6000, 'PEN', 'Titulado, colegiado y con regencia disponible.', 1, 11);

-- Nuevas Postulaciones
INSERT IGNORE INTO Postulaciones (Usuarioid, Publicacionesid, Estado) VALUES
(21, 23, 'En revisión'),
(22, 16, 'Recibida'),
(23, 10, 'Recibida'),
(24, 24, 'Recibida'),
(25, 5, 'Recibida'),
(26, 9, 'Recibida'),
(27, 7, 'Recibida'),
(28, 17, 'Recibida'),
(29, 4, 'Recibida'),
(30, 25, 'Recibida');

-- Solicitudes de Headhunter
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

-- Incidencias
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadorID, Tipo, EmpresaAfectadaID, PublicacionAfectadaID, Descripcion, EstadoIncidencia, AdminResolutorID, Resolucion, FechaResolucion) VALUES 
('INC0000001', 7, 'Información Falsa', 6, 9, 'La descripción del puesto no coincide con las tareas reales.', 'Resuelta', 1, 'Se contactó a la empresa', '2025-10-10 10:00:00'),                                                            
('INC0000002', 8, 'Salario Engañoso', 8, 11, 'El salario ofrecido es menor al publicado.', 'En Proceso', 1, NULL, NULL),
('INC0000003', 15, 'Proceso Injusto', 4, 6, 'El proceso de selección parece estar sesgado.', 'Abierta', NULL, NULL, NULL),
('INC0000004', 22, 'Publicación Duplicada', 1, 16, 'Esta oferta de trabajo ya ha sido publicada anteriormente.', 'Resuelta', 1, 'Se eliminó la publicación duplicada', '2025-10-11 11:00:00'),                    
('INC0000005', 11, 'Empresa Inexistente', 9, 25, 'La empresa no parece ser real.', 'En Proceso', 1, NULL, NULL),
('INC0000006', 6, 'Otro', 2, 3, 'El reclutador no se presentó a la entrevista.', 'Abierta', NULL, NULL, NULL),     
('INC0000007', 12, 'Información Falsa', 1, 2, 'Los requisitos son exagerados para el puesto.', 'Abierta', NULL, NULL, NULL),   
('INC0000008', 20, 'Salario Engañoso', 10, 15, 'No se especifica el tipo de contrato.', 'En Proceso', 1, NULL, NULL),
('INC0000009', 18, 'Proceso Injusto', 8, 12, 'No hubo feedback después de la entrevista.', 'Abierta', NULL, NULL, NULL),
('INC0000010', 25, 'Otro', 3, 5, 'La ubicación de la oficina es incorrecta.', 'Resuelta', 1, 'Se corrigió la ubicación', '2025-10-11 12:00:00');


-- Empresa que publica muchas ofertas en 24 horas (para alerta de ofertas sospechosas) CON TÍTULOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid, Fechapublicacion) VALUES
(31, 'Desarrollador Python Junior - Primer Empleo', 1, 2, 0x0, 'Desarrollador Python Junior', 5000, 'PEN', '1+ años con Python y Django', 1, 34, NOW() - INTERVAL 2 HOUR),
(32, 'Desarrollador Python Senior - Liderazgo', 1, 2, 0x0, 'Desarrollador Python Senior', 8000, 'PEN', '5+ años con Python y Flask', 1, 34, NOW() - INTERVAL 3 HOUR),
(33, 'Analista de Datos Python - Business Intelligence', 1, 2, 0x0, 'Analista de Datos Python', 6000, 'PEN', '3+ años con Pandas y NumPy', 1, 34, NOW() - INTERVAL 4 HOUR),
(34, 'Desarrollador Backend Python - APIs REST', 1, 2, 0x0, 'Desarrollador Backend Python', 7000, 'PEN', '3+ años con FastAPI', 1, 34, NOW() - INTERVAL 5 HOUR),
(35, 'Data Scientist Python - Machine Learning', 1, 2, 0x0, 'Data Scientist Python', 9000, 'PEN', '4+ años con Machine Learning', 1, 34, NOW() - INTERVAL 6 HOUR),
(36, 'Ingeniero DevOps Python - Infraestructura Cloud', 1, 2, 0x0, 'Ingeniero DevOps Python', 8500, 'PEN', '3+ años con AWS y Python', 1, 34, NOW() - INTERVAL 7 HOUR);
-- Otra empresa con múltiples publicaciones sospechosas
-- Otra empresa con múltiples publicaciones sospechosas CON TÍTULOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid, Fechapublicacion) VALUES
(37, 'Asistente Administrativo - Gestión Documentaria', 8, 3, 0x0, 'Asistente Administrativo', 2500, 'PEN', 'Manejo de Office', 1, 34, NOW() - INTERVAL 1 HOUR),
(38, 'Asistente Contable - Estados Financieros', 8, 3, 0x0, 'Asistente Contable', 2800, 'PEN', 'Conocimientos contables', 1, 34, NOW() - INTERVAL 2 HOUR),
(39, 'Asistente de Gerencia - Soporte Ejecutivo', 8, 3, 0x0, 'Asistente de Gerencia', 3000, 'PEN', 'Experiencia en secretariado', 1, 34, NOW() - INTERVAL 3 HOUR),
(40, 'Recepcionista Ejecutivo - Atención al Cliente', 8, 3, 0x0, 'Recepcionista Ejecutivo', 2200, 'PEN', 'Buena presencia', 1, 34, NOW() - INTERVAL 4 HOUR),
(41, 'Asistente de RRHH - Reclutamiento y Selección', 8, 3, 0x0, 'Asistente de RRHH', 2600, 'PEN', 'Conocimientos en reclutamiento', 1, 34, NOW() - INTERVAL 5 HOUR);

-- =============================================================================
-- DATOS PARA GENERAR ALERTAS DE USUARIOS EN RIESGO
-- =============================================================================

-- Usuario con múltiples reportes en la última semana (para alerta de usuario en riesgo)
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadoID, UsuarioReportadorID, Tipo, Descripcion, Fechaincidencia, EstadoIncidencia) VALUES
('INC0000011', 6, 7, 'Comportamiento Inapropiado', 'El usuario envía mensajes no solicitados de forma insistente', NOW() - INTERVAL 1 DAY, 'Abierta'),
('INC0000012', 7, 8, 'Información Falsa', 'El perfil contiene información académica falsa', NOW() - INTERVAL 2 DAY, 'Abierta'),
('INC0000013', 6, 9, 'Spam', 'Envía múltiples solicitudes de contacto no deseadas', NOW() - INTERVAL 3 DAY, 'Abierta'),
('INC0000014', 6, 10, 'Acoso', 'Comportamiento acosador en mensajes privados', NOW() - INTERVAL 4 DAY, 'Abierta');

-- Otro usuario con múltiples reportes
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadoID, UsuarioReportadorID, Tipo, Descripcion, Fechaincidencia, EstadoIncidencia) VALUES
('INC0000015', 11, 12, 'Información Falsa', 'Experiencia laboral exagerada', NOW() - INTERVAL 1 DAY, 'Abierta'),
('INC0000016', 11, 13, 'Comportamiento Inapropiado', 'Lenguaje ofensivo en entrevistas', NOW() - INTERVAL 2 DAY, 'Abierta'),
('INC0000017', 11, 14, 'Spam', 'Postulaciones masivas a ofertas no relacionadas', NOW() - INTERVAL 3 DAY, 'Abierta');

-- =============================================================================
-- DATOS PARA GENERAR ALERTAS DE CONTENIDO DUPLICADO
-- =============================================================================

-- Publicaciones con títulos duplicados (para alerta de contenido duplicado)
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid) VALUES
(42, 'Desarrollador Frontend React', 2, 3, 0x0, 'Desarrollador Frontend React', 6800, 'PEN', '3+ años con React y TypeScript', 1, 24),
(43, 'Desarrollador Frontend React', 3, 2, 0x0, 'Desarrollador Frontend React', 6500, 'PEN', '2+ años con React y JavaScript', 1, 1),
(44, 'Desarrollador Frontend React', 4, 3, 0x0, 'Desarrollador Frontend React', 7200, 'PEN', '4+ años con React y Redux', 1, 37),
(45, 'Desarrollador Frontend React', 5, 2, 0x0, 'Desarrollador Frontend React', 6000, 'PEN', '3+ años con React y CSS', 1, 11);

-- Más duplicados
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid) VALUES
(46, 'Community Manager', 6, 3, 0x0, 'Community Manager', 3500, 'PEN', 'Manejo de redes sociales', 1, 42),
(47, 'Community Manager', 7, 2, 0x0, 'Community Manager', 3200, 'PEN', 'Experiencia en contenido digital', 1, 21),
(48, 'Community Manager', 8, 3, 0x0, 'Community Manager', 3800, 'PEN', 'Creación de contenido viral', 1, 34);

-- =============================================================================
-- DATOS ADICIONALES PARA HACER MÁS REALISTA EL SISTEMA
-- =============================================================================

-- Más usuarios para tener datos variados
INSERT IGNORE INTO Usuarios (Usuarioid, Nombres, Apellidos, Genero, FechaNacimiento, Correo, Contrasena, Descripcion, Telefono, DNI, Distritoid, Rolid, Deshabilitado) VALUES
(31, 'Usuario', 'Bloqueado1', 'M', '1990-01-01', 'bloqueado1@email.com', SHA2('Temp1234', 256), 'Usuario deshabilitado por mal comportamiento', '999000031', '00000031', 1, 4, 1),
(32, 'Usuario', 'Bloqueado2', 'F', '1991-02-02', 'bloqueado2@email.com', SHA2('Temp1234', 256), 'Usuario deshabilitado por spam', '999000032', '00000032', 2, 4, 1),
(33, 'Carlos', 'Mendoza', 'M', '1992-03-15', 'carlos.mendoza@email.com', SHA2('Carlos123', 256), 'Desarrollador Full Stack con experiencia en múltiples tecnologías', '999000033', '00000033', 3, 4, 0);

-- Más incidencias variadas
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadoID, UsuarioReportadorID, Tipo, EmpresaAfectadaID, PublicacionAfectadaID, Descripcion, Fechaincidencia, EstadoIncidencia) VALUES
('INC0000018', 15, 16, 'Información Falsa', NULL, 6, 'El salario publicado no coincide con la oferta real', NOW() - INTERVAL 5 DAY, 'Resuelta'),
('INC0000019', 17, 18, 'Comportamiento Inapropiado', NULL, NULL, 'Lenguaje inapropiado en mensajes directos', NOW() - INTERVAL 6 DAY, 'En Proceso'),
('INC0000020', 19, 20, 'Spam', NULL, NULL, 'Envío masivo de solicitudes de amistad', NOW() - INTERVAL 7 DAY, 'Abierta'),
('INC0000021', 21, 22, 'Información Falsa', 1, 1, 'Requisitos de puesto no realistas', NOW() - INTERVAL 1 DAY, 'Abierta'),
('INC0000022', 23, 24, 'Acoso', NULL, NULL, 'Comentarios inapropiados en perfil', NOW() - INTERVAL 2 DAY, 'En Proceso');

-- Actualizar algunos usuarios para que tengan actividad reciente (para el dashboard de usuarios activos)
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 5 MINUTE WHERE Usuarioid IN (2, 3, 4, 5, 6, 7);
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 10 MINUTE WHERE Usuarioid IN (8, 9, 10, 11, 12);
UPDATE Usuarios SET ultimo_acceso = NOW() - INTERVAL 15 MINUTE WHERE Usuarioid IN (13, 14, 15, 16, 17);

-- Más postulaciones para tener datos en el dashboard
INSERT IGNORE INTO Postulaciones (Usuarioid, Publicacionesid, Estado, FechaPostulacion) VALUES
(18, 1, 'Recibida', NOW() - INTERVAL 1 DAY),
(19, 2, 'En revisión', NOW() - INTERVAL 2 DAY),
(20, 3, 'Aceptada', NOW() - INTERVAL 3 DAY),
(21, 4, 'Rechazada', NOW() - INTERVAL 4 DAY),
(22, 5, 'Recibida', NOW() - INTERVAL 1 DAY),
(23, 6, 'En revisión', NOW() - INTERVAL 2 DAY),
(24, 7, 'Aceptada', NOW() - INTERVAL 3 DAY),
(25, 8, 'Rechazada', NOW() - INTERVAL 4 DAY);

-- =============================================================================
-- DATOS PARA PRUEBAS ESPECÍFICAS DEL SISTEMA DE ALERTAS
-- =============================================================================

-- Empresa extremadamente sospechosa (más de 10 publicaciones en 24h) CON TÍTULOS
INSERT IGNORE INTO Publicaciones (Publicacionesid, Titulo, Empresaid, Usuarioid, FotodeEmpresa, Puestodetrabajo, Salario, Moneda, Requisitos, Estadoid, Distritoid, Fechapublicacion) VALUES
(49, 'Enfermero Auxiliar - Cuidados Básicos', 9, 2, 0x0, 'Enfermero Auxiliar', 2800, 'PEN', 'Técnico en enfermería', 1, 13, NOW() - INTERVAL 1 HOUR),
(50, 'Técnico de Laboratorio - Análisis Clínicos', 9, 2, 0x0, 'Técnico de Laboratorio', 3000, 'PEN', 'Conocimientos en análisis clínicos', 1, 13, NOW() - INTERVAL 2 HOUR),
(51, 'Recepcionista Médico - Atención al Paciente', 9, 2, 0x0, 'Recepcionista Médico', 2500, 'PEN', 'Experiencia en centros de salud', 1, 13, NOW() - INTERVAL 3 HOUR),
(52, 'Asistente Dental - Apoyo Odontológico', 9, 2, 0x0, 'Asistente Dental', 2700, 'PEN', 'Conocimientos odontológicos', 1, 13, NOW() - INTERVAL 4 HOUR),
(53, 'Fisioterapeuta - Rehabilitación', 9, 2, 0x0, 'Fisioterapeuta', 4500, 'PEN', 'Titulado y colegiado', 1, 13, NOW() - INTERVAL 5 HOUR),
(54, 'Nutricionista - Consulta Externa', 9, 2, 0x0, 'Nutricionista', 4000, 'PEN', 'Experiencia en consultorio', 1, 13, NOW() - INTERVAL 6 HOUR),
(55, 'Psicólogo Clínico - Terapia', 9, 2, 0x0, 'Psicólogo Clínico', 5000, 'PEN', 'Especialidad en terapia', 1, 13, NOW() - INTERVAL 7 HOUR),
(56, 'Técnico Radiólogo - Diagnóstico por Imágenes', 9, 2, 0x0, 'Técnico Radiólogo', 3500, 'PEN', 'Manejo de equipos médicos', 1, 13, NOW() - INTERVAL 8 HOUR),
(57, 'Administrador Hospitalario - Gestión Clínica', 9, 2, 0x0, 'Administrador Hospitalario', 4800, 'PEN', 'Gestión de centros de salud', 1, 13, NOW() - INTERVAL 9 HOUR),
(58, 'Coordinador Médico - Organización de Servicios', 9, 2, 0x0, 'Coordinador Médico', 5500, 'PEN', 'Experiencia en gestión clínica', 1, 13, NOW() - INTERVAL 10 HOUR),
(59, 'Gerente de Clínica - Administración Sanitaria', 9, 2, 0x0, 'Gerente de Clínica', 7000, 'PEN', 'Administración de centros médicos', 1, 13, NOW() - INTERVAL 11 HOUR);

-- Usuario extremadamente reportado
INSERT IGNORE INTO Incidencias (IncidenciasID, UsuarioReportadoID, UsuarioReportadorID, Tipo, Descripcion, Fechaincidencia, EstadoIncidencia) VALUES
('INC0000023', 25, 26, 'Información Falsa', 'Certificaciones académicas falsas', NOW() - INTERVAL 1 DAY, 'Abierta'),
('INC0000024', 25, 27, 'Comportamiento Inapropiado', 'Acoso laboral a través de la plataforma', NOW() - INTERVAL 1 DAY, 'Abierta'),
('INC0000025', 25, 28, 'Spam', 'Envío masivo de CV no solicitados', NOW() - INTERVAL 2 DAY, 'Abierta'),
('INC0000026', 25, 29, 'Información Falsa', 'Experiencia laboral inventada', NOW() - INTERVAL 2 DAY, 'Abierta'),
('INC0000027', 25, 30, 'Acoso', 'Mensajes inapropiados a reclutadores', NOW() - INTERVAL 3 DAY, 'Abierta'),
('INC0000028', 25, 6, 'Comportamiento Inapropiado', 'Suplantación de identidad', NOW() - INTERVAL 3 DAY, 'Abierta'),
('INC0000029', 25, 7, 'Spam', 'Postulaciones fraudulentas', NOW() - INTERVAL 4 DAY, 'Abierta'),
('INC0000030', 25, 8, 'Información Falsa', 'Referencias laborales falsas', NOW() - INTERVAL 4 DAY, 'Abierta');