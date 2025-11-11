SET FOREIGN_KEY_CHECKS = 0;
drop database if exists TelitoRRHH;
create database if not exists TelitoRRHH;
use TelitoRRHH;

create table if not exists Rol(
	Rolid int not null,
    Nombrerol varchar(20) unique not null,
    primary key (Rolid)
);

create table if not exists Zona(
	Zonaid int not null,
    Nombrezona varchar(20) not null,
    primary key (Zonaid)
);

create table if not exists Distritos(
	Distritoid int auto_increment,
    Nombredistrito varchar(50) unique not null,
    Zonaid int not null,
    foreign key (Zonaid) references Zona(Zonaid),
    primary key (Distritoid)
);

create table if not exists Empresas(
	Empresaid int auto_increment,
    FotodeEmpresa LONGBLOB,
    NombreEmpresa varchar(255) not null unique,
    Distritoid int not null,
    FechacreacionEmpresa timestamp not null default now(),
    email_contacto varchar(50),
    direccion varchar(255),
    foreign key (Distritoid) references Distritos(Distritoid),
    primary key (Empresaid)
);

create table if not exists InformacionDeContacto(
    Informaciondecontactoid int auto_increment,
    CorreoContacto varchar(100) not null unique,
    TelefonoContacto varchar(12) unique,
    Linkedin varchar(100) unique,
    Github varchar(100) unique,
    primary key (Informaciondecontactoid)
);

create table if not exists Usuarios(
	Usuarioid int auto_increment,
    Nombres varchar(70) not null,
    Apellidos varchar(70) not null,
    Genero enum('M','F','O') not null,
    FechaNacimiento date not null,
    Correo varchar(100) not null unique,
    Contrasena varchar(255) not null,
    Descripcion varchar(255),
    Direccion varchar(255),
    Telefono varchar(12) unique,
    DNI varchar(8) unique not null,
    Distritoid int not null,
    Rolid int not null,
    FotoPerfil LONGBLOB,
    FotoPortada LONGBLOB,
    CV_Archivo LONGBLOB,
    Nombre_CV varchar(255),
    Fechacreacionusuario timestamp default now(),
    ultimo_acceso timestamp default now(),
    Deshabilitado boolean not null default 0,
    CuentaActivada boolean not null default 0,
    ActivacionToken varchar(255),
    FechaExpiracionToken timestamp,
    Informaciondecontactoid int,
    Empresaid int,
    Visitas int default 0,
    CONSTRAINT checkdistritoid CHECK (distritoid > 0 AND distritoid < 43),
    CONSTRAINT checkrolid CHECK(Rolid between 1 and 4),
    foreign key (Informaciondecontactoid) references InformacionDeContacto(Informaciondecontactoid),
    foreign key (Empresaid) references Empresas(Empresaid),
    foreign key (Distritoid) references Distritos(Distritoid),
    foreign key (Rolid) references Rol(Rolid),
    primary key (Usuarioid)
);

create table if not exists Estados(
	Estadoid int auto_increment,
    Estado varchar(10) not null,
    primary key (Estadoid)
);

create table if not exists Publicaciones(
	Publicacionesid int auto_increment,
    Titulo varchar(255) not null,
    Empresaid int,
    Usuarioid int not null,
    Puestodetrabajo text not null,
    Salario decimal(10,2),
    Moneda char(3),
    Requisitos varchar(255) not null,
    Estadoid int,
    Fechapublicacion timestamp not null default now(),
    FechaCierre timestamp,
    Distritoid int,
    Visitas int default 0,
    foreign key (Distritoid) references Distritos(Distritoid),
    foreign key (Estadoid) references Estados(Estadoid),
    foreign key (Empresaid) references Empresas(Empresaid),
    foreign key (Usuarioid) references Usuarios(Usuarioid),
    primary key (Publicacionesid)
);

create table if not exists Incidencias(
	IncidenciasID varchar(30) not null,
    UsuarioReportadoID int,
    UsuarioReportadorID int not null,
    Tipo varchar(100) not null,
    PublicacionAfectadaID int,
    Fechaincidencia timestamp not null default now(),
    EstadoIncidencia ENUM('Abierta', 'En Proceso', 'Resuelta') NOT NULL DEFAULT 'Abierta',
    AdminResolutorID INT,
    Resolucion text,
    FechaResolucion TIMESTAMP,
    Descripcion varchar(255),
    Oculto boolean default 0,
    primary key (IncidenciasID),
	foreign key (UsuarioReportadoid) references Usuarios(Usuarioid),
    foreign key (UsuarioReportadorID) references Usuarios(Usuarioid),
    foreign key (PublicacionAfectadaID) references Publicaciones(Publicacionesid),
    foreign key (AdminResolutorID) references Usuarios(Usuarioid)
);
ALTER TABLE Incidencias
ADD CONSTRAINT CHK_UsuarioReportador_Diferente CHECK (UsuarioReportadoID IS NULL OR UsuarioReportadoID <> UsuarioReportadorID);

create table if not exists Shortlists (
	idShortlists INT NOT NULL AUTO_INCREMENT,
	nombreLista VARCHAR(70) NOT NULL,
	Empresaid INT,
	Usuarioid INT NOT NULL,
	PRIMARY KEY (idShortlists),
    foreign key (Usuarioid) references Usuarios (Usuarioid),
    foreign key (Empresaid) references Empresas(Empresaid)
);

create table if not exists CandidatosShortlist (
	idCandidatos INT NOT NULL AUTO_INCREMENT,
	Usuarioid INT NOT NULL,
	Notas varchar(255),
	Shortlists_idShortlists INT NOT NULL,
	PRIMARY KEY (idCandidatos),
    foreign key (Shortlists_idShortlists)
    references Shortlists (idShortlists),
    foreign key (Usuarioid)
    references Usuarios (Usuarioid)
);

create table if not exists Educacion (
	idEducacion INT NOT NULL AUTO_INCREMENT,
	Institucion VARCHAR(70) NOT NULL,
	Titulo VARCHAR(70),
	FechaFin DATE NOT NULL,
    FechaInicio DATE NOT NULL,
	Usuarioid INT NOT NULL,
	PRIMARY KEY (idEducacion, Usuarioid),
    foreign key (Usuarioid)
    references Usuarios (Usuarioid)
);

-- Recrear tabla Postulaciones con ENUM actualizado (incluye 'Rechazada')
DROP TABLE IF EXISTS Postulaciones;

create table Postulaciones(
    idPostulaciones INT NOT NULL AUTO_INCREMENT,
    FechaPostulacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Estado ENUM('Recibida', 'En revisión', 'Aceptada', 'Rechazada') NOT NULL DEFAULT 'Recibida',
    Publicacionesid INT NOT NULL,
    Usuarioid INT NOT NULL,
    PRIMARY KEY (idPostulaciones),
    foreign key (Publicacionesid) references Publicaciones(Publicacionesid),
    foreign key (Usuarioid) references Usuarios(Usuarioid)
);

create table if not exists Recomendaciones (
    RecomendacionID INT AUTO_INCREMENT,
    ShortlistID INT NOT NULL,
    RRHH_Usuarioid INT NOT NULL,
    HeadHunter_Usuarioid INT NOT NULL,
    FechaRecomendacion TIMESTAMP DEFAULT now(),
    Estado enum ('ACEPTADA','EN PROCESO', 'PENDIENTE', 'RECHAZADA') NOT NULL,
    foreign key (ShortlistID) references Shortlists(idShortlists),
    foreign key (RRHH_Usuarioid) references Usuarios(Usuarioid),
    foreign key (HeadHunter_Usuarioid) references Usuarios(Usuarioid),
    primary key (RecomendacionID)
);

create table if not exists Entrevistas (
	Entrevistasid INT NOT NULL AUTO_INCREMENT,
    Nombre varchar(50) not null,
	FechaInicio TIMESTAMP NOT NULL,
    FechaFin TIMESTAMP NOT NULL,
    Duracion VARCHAR(50),
	Lugar VARCHAR(45) NOT NULL,
	Tipo ENUM('Virtual', 'Presencial') NOT NULL,
	Usuarioid INT NOT NULL,
	RecomendacionID INT,
	PostulacionID INT,
    #añado descripción
    Descripcion VARCHAR(255),
	PRIMARY KEY (Entrevistasid),
	foreign key (Usuarioid)
    references Usuarios (Usuarioid),
    foreign key (RecomendacionID) references Recomendaciones(RecomendacionID),
    foreign key (PostulacionID) references Postulaciones(idPostulaciones)
);

create table if not exists ExperienciaLaboral (
	ExperienciaLaboralid INT NOT NULL AUTO_INCREMENT,
	Puesto VARCHAR(45) NOT NULL,
    empresa_trabajo VARCHAR(255) NOT NULL,
	FechaInicio DATE NOT NULL,
	FechaFin DATE,
	Descripcion varchar(255) NOT NULL,
	Usuarioid INT NOT NULL,
	PRIMARY KEY (ExperienciaLaboralid, Usuarioid),
    foreign key (Usuarioid) references Usuarios (Usuarioid)
);

create table if not exists Habilidades (
    Habilidadesid INT NOT NULL AUTO_INCREMENT,
    Habilidadnombre VARCHAR(45) NOT NULL,
    Tipo ENUM('Blanda', 'Técnica') NOT NULL,
    Usuarioid INT NOT NULL,
    PRIMARY KEY (Habilidadesid),
    foreign key (Usuarioid) references Usuarios (Usuarioid)
);

create table if not exists Idiomas (
    Idiomasid INT NOT NULL AUTO_INCREMENT,
    Idioma VARCHAR(45) NOT NULL,
    Nivel ENUM('Nativo', 'Avanzado', 'Intermedio', 'Básico') NOT NULL,
    Porcentaje INT DEFAULT 50,
    Usuarioid INT NOT NULL,
    PRIMARY KEY (Idiomasid),
    foreign key (Usuarioid) references Usuarios (Usuarioid)
);

create table if not exists ProyectosDestacados (
    ProyectoID INT AUTO_INCREMENT PRIMARY KEY,
    Usuarioid INT NOT NULL,
    TituloProyecto VARCHAR(100) NOT NULL,
    DescripcionProyecto TEXT,
    EnlaceProyecto VARCHAR(255),
    Etiquetas VARCHAR(255),
    FOREIGN KEY (Usuarioid) REFERENCES Usuarios(Usuarioid)
);

create table if not exists Certificaciones (
    CertificacionID INT AUTO_INCREMENT PRIMARY KEY,
    Usuarioid INT NOT NULL,
    NombreCertificacion VARCHAR(100) NOT NULL,
    NombreInstitucion VARCHAR(100),
    FechaObtencion DATE,
    FOREIGN KEY (Usuarioid) REFERENCES Usuarios(Usuarioid)
);

CREATE TABLE IF NOT EXISTS Solicitudes (
    idSolicitudes INT NOT NULL AUTO_INCREMENT,
    Estado ENUM('COMPLETADA', 'EN PROCESO', 'PENDIENTE', 'RECHAZADA') NOT NULL,
    Fechapublicacion TIMESTAMP NOT NULL DEFAULT current_timestamp,
    TiempoparaCubrir INT NOT NULL,
    Empresaid INT NOT NULL,
    Usuarioid INT,
    Publicacionesid INT NOT NULL,
    PRIMARY KEY (idSolicitudes, Empresaid),
    INDEX fk_Solicitudes_empresas_idx (Empresaid ASC) VISIBLE,
    INDEX fk_Solicitudes_usuarios1_idx (Usuarioid ASC) VISIBLE,
    INDEX fk_Solicitudes_publicaciones1_idx (Publicacionesid ASC) VISIBLE,
    CONSTRAINT fk_Solicitudes_empresas
    FOREIGN KEY (Empresaid)
    REFERENCES telitorrhh.empresas (Empresaid)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    CONSTRAINT fk_Solicitudes_usuarios1
    FOREIGN KEY (Usuarioid)
    REFERENCES telitorrhh.usuarios (Usuarioid)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
    CONSTRAINT fk_Solicitudes_publicaciones1
    FOREIGN KEY (Publicacionesid)
    REFERENCES telitorrhh.publicaciones (Publicacionesid)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

create table if not exists Visualizaciones (
    VisualizacionID INT AUTO_INCREMENT PRIMARY KEY,
    UsuarioVisualizadorID INT NOT NULL,
    UsuarioVistoID INT,
    PublicacionVistaID INT,
    FOREIGN KEY (UsuarioVisualizadorID) REFERENCES Usuarios(Usuarioid),
    FOREIGN KEY (UsuarioVistoID) REFERENCES Usuarios(Usuarioid),
    FOREIGN KEY (PublicacionVistaID) REFERENCES Publicaciones(Publicacionesid),
    CONSTRAINT chk_vista_publicacion CHECK (UsuarioVistoID IS NOT NULL OR PublicacionVistaID IS NOT NULL),
    CONSTRAINT chk_vista_usuario CHECK (UsuarioVistoID IS NULL OR UsuarioVisualizadorID != UsuarioVistoID)
);

-- Tabla para tokens de recuperación de contraseña
CREATE TABLE IF NOT EXISTS Password_Reset_Tokens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    correo VARCHAR(100) NOT NULL,
    token VARCHAR(100) UNIQUE NOT NULL,
    fecha_expiracion TIMESTAMP NOT NULL,
    usado BOOLEAN DEFAULT FALSE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_token (token),
    INDEX idx_correo (correo),
    INDEX idx_expiracion (fecha_expiracion)
);

