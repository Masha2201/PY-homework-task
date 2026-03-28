--SELECT - запросы Задание № 2

--1) Название и продолжительность самого длительного трека

select track_name, track_duration from track 
order by  track_duration desc limit 1;

--2) Название треков, продолжительность которых не менее 3,5 минут

select track_name  from track 
where track_duration >= 210;

--3) Названия сборников, вышедших в период с 2018 по 2020год включительно

select collection_name from collection 
where release between '2018.01.01' and '2020.12.31';

--4) Исполнители, чье имя состоит из одного слова 

select performes_name from performes
where performes_name not like '% %';

--5) Названия треков, которые содержат слово "мой" или "my"
 
select track_name from track 
where track_name ilike '% мой %' 
or track_name ilike '% my %'
or track_name ilike 'my %'
or track_name ilike 'мой %'
or track_name ilike '% my'
or track_name ilike '% мой'
or track_name ilike 'my'
or track_name ilike 'мой';


-- SELECT - запросы задание № 3

--1) Количество исполнителей в каждом жанре

select jenre_id, count(performes_id) from jenre_performes			-- количество строк исполнителей в столбце jenre_id
group by jenre_id ;


--2) Количество треков, вошедших в альбомы 2019-2020 годов

select count(track_name) from track a 
left join album b on a.album_id = b.id                            -- Объединение таблиц album и track по id album
where b.year_create between '2019-01-01' and '2020-12-31';

--3) Средняя продолжительность треков по каждому альбому

select album_id,  AVG(track_duration) from track				--Вычислим среднее значение продолжительности трека
group by album_id												-- Группировка по столбцу album_id в таблице track 
order by AVG(track_duration) desc;                              -- сортировка по убыванию

--4) Все исполнители, которые не выпустили альбом в 2020 году

select a.performes_name from performes a
left join performes_album b on a.id = b.performes_id 
left join album c on b.album_id = c.id
where year_create  between '2020-01-01' and '2020-12-31';

--5) Названия сборников, в которых присутствует конкретный исполнитель


select a.collection_name from collection a
left join track_collection b on a.id = b.collection_id
left join track c on b.track_id = c.id 
left join album d on c.album_id = d.id 
left join performes_album e on d.id = e.album_id
left join performes i on e.performes_id = i.id 
where performes_name  ilike '%Sade%';
