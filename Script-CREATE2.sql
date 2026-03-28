CREATE table if not EXISTS jenre (                             --таблица жанр
	id SERIAL PRIMARY KEY,
	jenre_name varchar(60) NOT NULL
 );
CREATE table if not EXISTS performes (                         -- таблица исполнители
	id SERIAL PRIMARY KEY,
	performes_name varchar(60) NOT NULL
 );
CREATE table if not exists jenre_performes (                   --связь М-М таблицы Jenre и Performes
 	id SERIAL primary key,
 	jenre_id integer not null references jenre(id),
 	performes_id integer not null references performes(id)
 );
create table if not exists album (                               --таблица альбом
 	id SERIAL primary key,
 	album_name varchar(60) not null,
 	year_create date 
 	check (year_create >= '2018-01-01' and year_create <= '2022-01-01')         -- ограничения по дате 
 );
create table if not exists performes_album (                       --связь М-М таблицы Performes и Album
 	id SERIAL primary key,
 	performes_id integer not null references performes(id),
 	album_id integer not null references album(id)
 	);
create table if not exists track (                                 --таблица трек 
 	id SERIAL primary key,
 	album_id integer not null references album(id),                
 	track_name varchar(80) not null,
 	track_duration integer not null                         
 );
create table if not exists collection (                           --таблица коллекция 
 	id SERIAL primary key,
 	collection_name varchar(60) not null,
 	release date          
 );
create table if not exists track_collection (                    -- связь М-М таблицы Track и Collection
 	id SERIAL primary key,
 	track_id integer not null references track(id),
 	collection_id integer not null references collection(id)
 );