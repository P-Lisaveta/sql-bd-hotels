-- Выбрать все занятые номера с информацией о гостях

SELECT rooms.number, g.name, g.phone FROM rooms
JOIN rentals r on rooms.id = r.room_id
JOIN guests g on r.guest_id = g.id
WHERE r.status = 'active' AND r.start_date <= now() AND (r.end_date IS NULL OR r.end_date > now());

--Найти самые востребованные категории номеров

SELECT categories.id, categories.type, COUNT(r2.id) AS rent_count FROM categories
JOIN rooms r on categories.id = r.category_id
JOIN rentals r2 on r.id = r2.room_id
GROUP BY categories.id, categories.type
ORDER BY rent_count DESC
LIMIT 5;

--Рассчитать выручку за текущий месяц по категориям

SELECT categories.type, SUM(rentals.total_price) AS revenue
FROM categories
LEFT JOIN rooms ON categories.id = rooms.category_id
LEFT JOIN rentals  on rooms.id = rentals.room_id AND rentals.status = 'active'
                          AND DATE_TRUNC('month', rentals.start_date) = DATE_TRUNC('month', now())
GROUP BY categories.type
    ORDER BY revenue;

--Выбрать постоянных гостей (кто останавливался более 3 раз)

SELECT guests.id, guests.name, guests.phone FROM guests
JOIN rentals on guests.id = rentals.guest_id
WHERE rentals.status = 'active' OR rentals.status = 'cancelled'
GROUP BY guests.id, guests.name, guests.phone
HAVING COUNT(rentals.id) >3;

--Найти все свободные номера для интервала (дан интервал с 15.05.2026 по 20.05.2026)

SELECT rooms.id, rooms.number FROM rooms
JOIN categories ON categories.id = rooms.category_id
LEFT JOIN rentals on rooms.id = rentals.room_id AND rentals.start_date <= '2026-05-20' AND (rentals.end_date >= '2026-05-15' OR rentals.end_date IS NULL)
WHERE status = 'active' AND rentals.room_id IS NULL;