insert into web_site                -- Заполнение таблицы web-site
  (site_name)
  values ('music');

select * from web_site              --Запрос для просмотра Id таблицы web-site

insert into jenre                    -- Заполнение таблицы Jenre
 (web_site_id, jenre_name)
 values 
 (1,'рок'),
 (1,'поп'),
 (1,'джаз');

insert into performes (performes_name)      --Заполнение таблицы Performes (Исполнители)
 values
 ('Король и Шут'),
 ('Anna Asti'),
 ('Zivert'),
 ('Frank Sinatra'),
 ('Sade');


select * from jenre                       
select * from performes
insert into jenre_performes (jenre_id,performes_id)   --Заполнение таблицы Jenre_Performes связь м-м
values 
(3, 1),												-- рок - Король и Шут 
(4, 2),												-- поп - Anna Asti
(4, 3),												-- поп - Zivert
(5, 4),												-- джаз - Frank Sinatra
(5, 5),												-- джаз - Sade
(5, 3);												-- джаз - Zivert

select * from jenre_performes


insert into album (album_name, year_create)     --Заполение таблицы Album
 values 
 ('Будь как дома','2017-01-01'),
 ('Акустический альбом','2018-01-01'),
 ('2022','2022-01-01'),
 ('Vinil','2019-01-01'),
 ('Chicago Album','2020-01-01'),
 ('A jolly christmas','2019-01-01'),
 ('The best of Sade','2018-01-01'),
 ('San Diego','2020-01-01');

select *from album                                --Запрос для просмотра ID таблицы album
select * from jenre                               -- Запрос для просмотра ID таблицы jenre


insert into jenre_album (jenre_id, album_id)
values 
(3,1),                                              -- рок - 'Будь как дома'
(3,2),												-- рок - 'Акустический альбом'
(4,3),												-- поп - '2022'
(4,4),												-- поп - 'Vinil'
(5,4),												-- джаз -'Vinil'
(5,5),												-- джаз -'Chicago Album'
(5,6),												-- джаз - 'A jolly christmas'
(5,7),												-- джаз - 'The best of Sade'
(5,8);												-- джаз - 'San Diego'


insert into track (album_id, track_name,track_duration)  --Заполнение таблицы Track
values 
 (1,'Лесник', 240),
 (2,'Кукла колдуна',236),
 (3,'По барам', 243),
 (4,'Credo', 192),
 (5,'Chicago', 300),
 (6,'Jingle Bells', 225),
 (7,'Paradise', 175),
 (8,'Pearls', 225)
 (8, 'My gerls', 226),
 (7, 'my boys', 256);

insert into collection (collection_name, release)  --Заполение таблицы Collection
values 
('Платиновая коллекция', '2022.01.01'),
('Muzkalina', '2020.01.01'),
('SmootJazz', '2018.01.01'),
('Лучшие песни РОК', '2017.01.01');


select * from collection 								--Запрос для просмотра ID таблицы collection
select * from track										--Запрос для просмотра ID таблицы track

insert into track_collection (track_id, collection_id)   --Заполнение таблицы Track - Collection связь М-М таблицы 
values 
(1,1),												    --'Лесник' - 'Платиновая коллекция'
(2,4),													--'Кукла колдуна' - 'Лучшие песни РОК'
(3,2),													--'По барам' - 'Muzkalina'
(4,2),													--'Credo' - 'Muzkalina'
(5,3),													--'Chicago' - 'SmootJazz'
(6,1),													--'Jingle Bells' - 'Платиновая коллекция'
(7,1),													--'Paradise' - 'Платиновая коллекция'
(8,1),													--'Pearls' - 'Платиновая коллекция'
(9,2),													--'My gerls' - 'Muzkalina'
(10,1),													--'my boys' - 'Платиновая коллекция'
(1,4),													--'Лесник' - 'Лучшие песни РОК'
(2,4),													--'Кукла колдуна' - 'Лучшие песни РОК'
(6,3);													--'Jingle Bells' - 'SmootJazz'

