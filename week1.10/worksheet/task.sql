-- W1
   SELECT m.membership, COUNT(t.trip_id) AS trips_taken, ROUND(SUM(t.cost), 2) as total_cost
   FROM members m JOIN trips t ON m.member_id = t.member_id
   GROUP BY m.membership
   ORDER BY trips_taken DESC;
-- W2
   SELECT m.first_name, m.last_name, COUNT(t.trip_id)
   FROM members m JOIN trips t ON m.member_id = t.member_id
   GROUP BY m.member_id
   HAVING COUNT(t.trip_id) > 10
   ORDER BY COUNT(t.trip_id) DESC, m.last_name ASC;
-- W3
   SELECT t.trip_id, m.last_name, s.name, t.duration_mins
   FROM trips t JOIN members m ON m.member_id = t.member_id
   JOIN stations s ON s.station_id = t.start_station
   WHERE t.duration_mins > 60
   ORDER BY t.duration_mins DESC;
-- W4
   SELECT s.name, COUNT(t.trip_id)
   FROM stations s JOIN trips t ON s.station_id = t.start_station
   WHERE t.start_time LIKE '2026-11%'
   GROUP BY t.start_station
   HAVING COUNT(t.trip_id) > 5
   ORDER BY COUNT(t.trip_id) DESC, s.name ASC;
-- W5
   SELECT m.last_name, ROUND(SUM(t.cost), 2) AS cost_sum
   FROM trips t JOIN members m ON m.member_id = t.member_id
   JOIN bikes b ON t.bike_id = b.bike_id
   WHERE b.bike_type = 'electric'
   GROUP BY m.member_id
   HAVING SUM(t.cost) > 50
   ORDER BY SUM(t.cost) DESC;