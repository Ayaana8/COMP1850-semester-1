SELECT rating, COUNT(rating) FROM reviews GROUP BY rating; 
SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine HAVING COUNT(*) > 3;