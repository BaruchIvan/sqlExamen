drop database if exists examen2IBFT;
-- 1.1 
create database examen2IBFT;
-- 1.2
use examen2IBFT;
-- 1.3
source C:\Users\Baruch\Downloads\datos_examen2.sql

-- 1.4
show tables;

-- 2.1
create table peliculas(
id int unsigned not null auto_increment primary key,
titulo varchar(200) not null unique,
anio int not null);

create table generos(
id int unsigned not null auto_increment primary key,
nombre varchar(100) not null unique
);

create table peli_genero(
id_peli int unsigned not null,
id_genero int unsigned not null,
primary key(id_peli, id_genero),
constraint fk_peli_t foreign key(id_peli) references peliculas(id),
constraint fk_genero_t foreign key(id_genero) references generos(id)
);

-- 2.2
desc peliculas;

desc generos;

desc peli_genero;
-- 3.1
insert into generos(nombre) values('Aventura'),
('Thriller'),
('Sci-Fi'),
('Fantasia'),
('Drama'),
('Romance'),
('Comedia');

insert into peliculas(titulo, anio) values
('Supernova',2000),
('Jumanji',1995),
('28 days',2000),
('Ordinary Miracle', 1978),
('Our family wedding', 2010);

insert into peli_genero values 
(1,1),
(1,2),
(1,3),
(2,1),
(2,4),
(3,5),
(4,4),
(4,6),
(5,7);


-- 3.2
select * from peliculas;
select * from generos;
select * from peli_genero;

-- 4
select p.titulo, 
p.anio as año,
group_concat(g.nombre order by g.id separator ' | ' ) as generos
from peliculas as p
join peli_genero as pg on pg.id_peli= p.id
join generos as g on pg.id_genero = g.id
group by 1
order by p.id;

-- 5
update autos set color = concat(substr(color,1,1),lcase(substr(color,2,12)));

-- 6
delete 
from autos
where unidad like '%piel%' and modelo = 2010 and 
(color like 'Rojo%' or color like 'Gris%');


-- 7 
select id, titulo, autor, puntaje
from libros
where autor = 'Isabel Allende' and 
(length(titulo)>5 and length(titulo)<20)
order by 2 desc;

-- 7.2
select * 
from libros
where titulo like '% dia%' or titulo like '%noche%'
order by 2;

-- 8 
select e.cve_edo, 
e.estado as Estado, 
lpad(format(mm.pobla,0),length('Población femenina'), ' ')as 'Población femenina'
from estados as e
join (select clave_edo as cve_edo, sum(pob_fem) as pobla
from municipios 
group by 1
having sum(pob_fem)  = (select min(fem)
from (select clave_edo, sum(pob_fem) as fem from municipios group by 1) as r)
) as mm using(cve_edo);


use pixup;

-- 9

select 
id_disco, 
titulo as Disco, 
count(distinct id_artista) as 'Num. máximo de artistas'
from disco
join disco_cancion using(id_disco)
group by 1
having count(distinct id_artista)=(select max(artes)
from (select id_disco, count(distinct id_artista) as artes
from disco
join disco_cancion using(id_disco)
group by 1) as gene);

-- 10
select 'Géneros musicales' as Tabla,
concat('Tiene ',
count(distinct id_genero),
' registros de los cuales ',
count(distinct(case when id_cancion is null then id_genero end)),
' no han sido ultilizados') as Detalles
from genero
left join disco_cancion using(id_genero)
union
select 'Idiomas' as Tabla,
concat('Tiene ',
count(distinct i.id_idioma),
' registros de los cuales ',
count(distinct(case when id_cancion is null then id_idioma end)),
' no han sido asignados') as Detalles
from idioma as i
left join disco_cancion as dc using(id_idioma)
union
select 'Discos' as Tabla,
concat('Tiene ',
count(distinct id_disco),
' registros de los cuales ',
count(distinct (case when id_cancion is null then id_disco end)),
' no tienen canciones'
) as detalles
from disco as d
left join disco_cancion as dc using(id_disco)
union
select 'Canciones' as Tabla,
concat(
'Tiene ',
count(distinct id_cancion),
' registros de los cuales ',
count(distinct case when id_disco is null then id_cancion end),
' no tienen disco'
) as Detalles
from cancion as c
left join disco_cancion as dc using(id_cancion)
union
select 'Artistas' as Tabla,
concat(
'Tiene ',
count(distinct id_artista),
' registros de los cuales ',
count(distinct case when id_cancion is null then id_artista end),
' no tienen discos'
) as Detalles
from artista as a
left join disco_cancion as dc using(id_artista);