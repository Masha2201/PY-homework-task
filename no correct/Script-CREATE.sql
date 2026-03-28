CREATE table if not EXISTS web_site (
	id SERIAL PRIMARY KEY,
	site_name varchar(60) NOT NULL
 );


create table if not exists jenre (
	id SERIAL primary key,
	web_site_id integer not null references web_site(id),
	jenre_name varchar(60) not null 
);


CREATE table if not exists performes (
 	id SERIAL primary key,
 	performes_name varchar(60) not NULL
 );


CREATE table if not exists jenre_performes (                   --связь М-М таблицы Jenre и Performes
 	id SERIAL primary key,
 	jenre_id integer not null references jenre(id),
 	performes_id integer not null references performes(id)
 );

create table if not exists album (
 	id SERIAL primary key,
 	album_name varchar(60) not null,
 	year_create date check (year_create >= '2017-01-01'),  --ввела ограничения по дате 
 	check (year_create >= '2022-01-01')
 );


create table if not exists jenre_album (                  --связь М-М таблицы Jenre и Album
 	id SERIAL primary key,
 	jenre_id integer not null references jenre(id),
 	album_id integer not null references album(id)
 );

create table if not exists track (
 	id SERIAL primary key,
 	album_id integer not null references album(id),
 	track_name varchar(80) not null,
 	track_duration integer not null                         -- изменила тип *продолжительность трека на INEGER
 );


create table if not exists collection (
 	id SERIAL primary key,
 	collection_name varchar(60) not null,
 	release date          
 );



create table if not exists track_collection (                    -- связь М-М таблицы Track и Collection
 	id SERIAL primary key,
 	track_id integer not null references track(id),
 	collection_id integer not null references collection(id)
 );



