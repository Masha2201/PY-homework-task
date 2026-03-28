--SELECT - запросы Задание № 2

--1) Название и продолжительность самого длительного трека

select track_name, track_duration from track 
order by  track_duration desc limit 1

--2) Название треков, продолжительность которых не менее 3,5 минут
select track_name  from track 
where track_duration >= 210

--3) Названия сборников, вышедших в период с 2018 по 2020год включительно
select collection_name from collection 
where release between '2018.01.01' and '01.01.2021'

--4) Исполнители, чье имя состоит из одного слова 
select performes_name from performes
where performes_name not like '% %'
 
--5) Названия треков, которые содержат слово "мой" или "my"
select track_name from track 
where track_name like '%мой%' or track_name like '%my%'

-- SELECT - запросы задание № 3
--1) Количество исполнителей в каждом жанре
select * from jenre_performes
select jenre_id, count(performes_id) from jenre_performes			-- количество строк исполнителей в столбце jenre_id
group by jenre_id													--группировка даных в столбце jenre_id

--2) Количество треков, вошедших в альбомы 2019-2020 годов
select * from album 
select * from track

select count(track_name) from track a 
left join album b on a.album_id = b.id                            -- Объединение таблиц album и track по id album
where b.year_create between '2019-01-01' and '2020-01-01'

--3) Средняя продолжительность треков по каждому альбому
select * from track

select album_id,  AVG(track_duration) from track				--Вычислим среднее значение продолжительности трека
group by album_id												-- Группировка по столбцу album_id в таблице track 
order by AVG(track_duration) desc                               -- сортировка по убыванию


--4) Все исполнители, которые не выпустили альбом в 2020 году
select * from album 
select * from jenre
select * from performes
select * from jenre_album
select * from jenre_performes

select d.performes_name, a.year_create, a.album_name from album a
left join jenre_album b on a.id = b.album_id 
left join jenre_performes c  on  b.jenre_id = c.jenre_id
left join performes d on  c.performes_id = d.id
where year_create  between '2020-01-01' and '2020-12-31'

--5) Названия сборников, в которых присутствует конкретный исполнитель 
select * from performes
select * from jenre
select * from jenre_performes
select * from album 
select * from jenre_album
select * from track
select * from track_collection 
select * from collection

select collection_name from collection c
full join track_collection tc on c.id = tc.collection_id 
full join track t on tc.collection_id = t.id
full join album a on t.album_id = a.id 
full join jenre_album ja on a.id = ja.album_id 
full join jenre_performes jp  on  ja.jenre_id = jp.jenre_id
full join performes p on jp.performes_id = p.id
where performes_name  like '%Asti%'
