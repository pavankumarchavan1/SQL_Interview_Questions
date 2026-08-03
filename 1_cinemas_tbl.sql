-- Given a table find the consecutive seats in a cinema hall.

select * from 1_cinemas_tbl;

INSERT INTO 1_cinemas_tbl VALUES (1, 1);
INSERT INTO 1_cinemas_tbl VALUES (2, 0);
INSERT INTO 1_cinemas_tbl VALUES (3, 1);
INSERT INTO 1_cinemas_tbl VALUES (4, 0);
INSERT INTO 1_cinemas_tbl VALUES (5, 1);
INSERT INTO 1_cinemas_tbl VALUES (6, 1);
INSERT INTO 1_cinemas_tbl VALUES (7, 1);
INSERT INTO 1_cinemas_tbl VALUES (8, 0);
INSERT INTO 1_cinemas_tbl VALUES (9, 1);
INSERT INTO 1_cinemas_tbl VALUES (10, 1);

-- o/p
-- seat_id
-- 5,6,7,9,10

SELECT * FROM 1_cinemas_tbl;
WITH cte AS (
	SELECT seat_id, free, LAG(free) OVER(rows between 1 preceding and current row) as previous_row,
	LEAD(free) OVER(rows between 1 preceding and 1 following) as next_row
	FROM 1_cinemas_tbl
    )
SELECT seat_id, free
FROM cte
WHERE free = 1 AND (previous_row = 1 OR next_row = 1)
ORDER BY seat_id;
