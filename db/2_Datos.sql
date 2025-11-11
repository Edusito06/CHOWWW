SET FOREIGN_KEY_CHECKS = 0;
use TelitoRRHH;

insert ignore into Rol (Rolid, Nombrerol) 
values
(1, 'Admin'),
(2, 'RRHH'),
(3, 'HeadHunter'),
(4, 'Postulante');

insert ignore into Estados (Estado) 
values
('Activa'), ('Cerrada');

insert ignore into Zona(Nombrezona,Zonaid)
values
('Norte',1), 
('Sur',2), 
('Este',3), 
('Oeste',4);

insert ignore into Distritos(Nombredistrito, Zonaid)
values
('Ancon', 1),
('Santa Rosa', 1),
('Carabayllo', 1),
('Puente Piedra', 1),
('Comas', 1),
('Los Olivos', 1),
('San Martin de Porres', 1),
('Independencia', 1),
('San Juan de Miraflores', 2),
('Villa María del Triunfo', 2),
('Villa el Salvador', 2),
('Pachacamac', 2),
('Lurin', 2),
('Punta Hermosa', 2),
('Punta Negra', 2),
('San Bartolo', 2),
('Santa Maria del Mar', 2),
('Pucusana', 2),
('San Juan de Lurigancho', 3),
('Lurigancho/Chosica', 3),
('Ate', 3),
('El Agustino', 3),
('Santa Anita', 3),
('La Molina', 3),
('Cieneguilla', 3),
('Rimac', 4),
('Cercado de Lima', 4),
('Breña', 4),
('Pueblo Libre', 4),
('Magdalena', 4),
('Jesus María', 4),
('La Victoria', 4),
('Lince', 4),
('San Isidro', 4),
('San Miguel', 4),
('Surquillo', 4),
('San Borja', 4),
('Santiago de Surco', 4),
('Barranco', 4),
('Chorrillos', 4),
('San Luis', 4),
('Miraflores', 4);