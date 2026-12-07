UPDATE driver_rota 
SET mgr_phone = '0770 900921'
WHERE driver_id = 3
AND shift_date = '2026-12-01';

SELECT * 
FROM driver_rota 
WHERE zone_manager = 'Dan Okafor';