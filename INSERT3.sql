insert into jenre (jenre_name)                        -- Заполнение таблицы жанр
 values 
 ('рок'),
 ('поп'),
 ('джаз');

insert into performes (performes_name)                --Заполнение таблицы исполнители
 values
 ('Король и Шут'),
 ('Anna Asti'),
 ('Zivert'),
 ('Frank Sinatra'),
 ('Sade');

insert into jenre_performes (jenre_id,performes_id)   --Заполнение таблицы Jenre_Performes связь м-м
values 
(1, 1),												
(2, 2),												
(3, 3),												
(3, 4),												
(3, 5),												
(2, 3);	

insert into album (album_name, year_create)             --Заполение таблицы альбом
 values 
 ('Акустический альбом','2018-01-01'), 
 ('2022','2021-01-01'),
 ('Vinil','2019-01-01'),
 ('Chicago Album','2020-01-01'),
 ('A jolly christmas','2019-01-01'),
 ('San Diego','2020-01-01');

insert into performes_album (performes_id, album_id)   --Заполнение таблицы performes_album связь м-м
values 
(1,29),                                              
(2,30),												
(3,31),												
(4,32),												
(4,33),												
(5,34),												
(5,33);			

insert into track (album_id, track_name,track_duration)  --Заполнение таблицы трек
values 
 (29,'one my gerls', 240),
 (31,'my boys', 236),
 (32,'мой друг', 243),
 (32,'любимой', 192),
 (34,'ты мой', 300),
 (33,'mystery', 225),
 (30,'army', 175),
 (29,'oh mysql', 225),
 (31,'dog my friend', 226),
 (31, 'мой', 223);
 
insert into collection (collection_name, release)         --Заполение таблицы коллекция
values 
('Платиновая коллекция', '2022-01-01'),
('Muzkalina', '2020-01-01'),
('SmootJazz', '2018-01-01'),
('Лучшие песни РОК', '2017-01-01');

insert into track_collection (track_id, collection_id)   --Заполнение таблицы Track - Collection связь М-М таблицы 
values
(1,2),
(1,3),
(2,3),
(3,4),
(4,2),
(4,3),
(5,2),
(6,1),
(7,2),
(9,1);