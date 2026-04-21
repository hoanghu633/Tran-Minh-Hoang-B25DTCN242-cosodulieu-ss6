SELECT r.hotel_id, r.room_name, r.price_per_night
FROM Rooms r
JOIN (
    SELECT hotel_id, MIN(price_per_night) AS min_price
    FROM Rooms
    GROUP BY hotel_id
) t ON r.hotel_id = t.hotel_id 
   AND r.price_per_night = t.min_price;