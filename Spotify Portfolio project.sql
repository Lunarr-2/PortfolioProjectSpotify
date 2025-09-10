SELECT * 
FROM SpotifyData

--show top 5 Artist with the most Streams
--
SELECT Artist, "Track Name", sum(Streams) as total_streams
FROM SpotifyData
GROUP by Artist, "Track Name"
ORDER by total_streams DESC
Limit 5

--
--top 10 streamed song in ec
SELECT  "Track Name", sum(Streams) as total_streams,Region
FROM SpotifyData
Where Region like 'ec'
GROUP by "Track Name"
ORDER by total_streams DESC
Limit 10

--no of time song was streamed 
SELECT  "Track Name", Streams  , Region, date
FROM SpotifyData
Where 
Region like 'ec' and 
"Track Name" like 'Shape of You'
ORDER by date
--Limit 10

----listening trend over time (how may times it was listened to and with what frequency)
SELECT  "Track Name", sum(Streams)  as total_streams, date
FROM SpotifyData
Where Region like 'hu' and "Track Name" like 'Shape of You'
GROUP by  "Track Name",date
ORDER by date

--no of times artist was streamed (Dua lipa)

SELECT  Artist,"Track Name", sum(Streams) as total_streams  , Region, date
FROM SpotifyData
Where Artist like 'Dua lipa'
GROUP by Artist, "Track Name", Region
ORDER by Region


--what Region was song most Streamed

SELECT Region, SUM(Streams) AS total_streams
FROM SpotifyData
WHERE "Track Name" = 'Blow Your Mind (Mwah)'
GROUP BY Region
ORDER BY total_streams DESC;


---- top 10 regions dualipa was listen to
SELECT Region, SUM(Streams) AS total_streams
FROM SpotifyData
WHERE Artist = 'Dua Lipa'
GROUP by Region
ORDER by total_streams DESC
LIMIT 11


SELECT  Artist, sum(Streams) as total_streams 
FROM SpotifyData
Where 
--Artist like 'Dua lipa' and  
Region = 'hu' and Artist not NULL
GROUP by Artist
ORDER by total_streams DESC
LIMIT 10


---
SELECT Artist,sum(Streams) as total_streams, region
FROM SpotifyData
GROUP by Artist


--top 10 artist in hu 
SELECT Artist, sum(Streams) as total_streams
FROM SpotifyData
WHERE region = 'hu' and Artist is not null
GROUP by Artist
order by total_streams desc
LIMIT 10

-- latest track from top 10 artist in hu 
SELECT Artist, "Track Name", sum(Streams) as total_streams, max(date) as  date
FROM SpotifyData
WHERE region = 'hu' and Artist is not null
GROUP by Artist
LIMIT 10


---top 10 least listened to stream in hu by artist 
SELECT Artist, sum(Streams) as total_streams
FROM SpotifyData
WHERE region = 'hu' 
GROUP by Artist 
ORDER by total_streams 
LIMIT 10


---top 10 artist with name starting with D in hu 
SELECT Artist, sum(Streams) as total_streams
FROM SpotifyData
WHERE region = 'hu'  AND Artist like 'D%'
GROUP by Artist
ORDER by total_streams DESC
LIMIT 10 


---where was artist most listened to?
SELECT Artist, Region, sum(Streams) as total_streams
FROM SpotifyData
GROUP by Artist, Region
ORDER by total_streams desc 

---where was artist must listened to?
SELECT Artist, Region, sum(Streams) as total_streams
FROM SpotifyData
GROUP by Region
ORDER by total_streams desc 

------ artist trends over time 
CREATE VIEW ArtistTrend as 
SELECT Artist, date, sum(Streams) as total_streams
FROM SpotifyData
GROUP by date, Artist
ORDER by date 





------old vs new songs
SELECT Artist,"track name", min(date) as first_listened, max(date) as last_listened, sum(Streams) as total_streams
FROM SpotifyData
GROUP by Artist,"Track Name"
ORDER by last_listened desc 




--- Average ranking  of track
SELECT "Track Name", COUNT(*) AS days_on_chart, MIN(Position) AS best_position
FROM SpotifyData
GROUP BY "Track Name"
ORDER BY days_on_chart DESC
LIMIT 50;

--- Average ranking  of Artist 
SELECT Artist, COUNT(*) AS days_on_chart, MIN(Position) AS best_position
FROM SpotifyData
GROUP BY Artist
ORDER BY days_on_chart DESC
LIMIT 50;


--percentage of artist streams
------------------
SELECT Region,
    Artist,
    SUM(Streams) AS total_streams,
	 SUM(SUM(Streams)) OVER (PARTITION BY Region) AS global_streams,
    ROUND(100.0 * SUM(Streams) / SUM(SUM(Streams)) OVER (PARTITION BY Region), 2) AS market_share_pct
FROM SpotifyData
GROUP BY Region, Artist
ORDER BY Region, market_share_pct DESC;


--top artist per month
SELECT Artist, strftime('%m', date) AS month  , sum(Streams) as total_streams
FROM SpotifyData
GROUP by Artist, month
ORDER by total_streams DESC



