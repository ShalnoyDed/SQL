CREATE TABLE perf_test(
	id int,
	reason text COLLATE "C",
	annotation text COLLATE "C"
);

INSERT INTO perf_test (id, reason, annotation)
SELECT s.id, md5(random()::text), null 
FROM generate_series(1,10000000) as s(id)
ORDER BY random();

UPDATE perf_test
SET annotation = UPPER(md5(random()::text));

EXPLAIN
SELECT * 
FROM perf_test
WHERE id = 3700000

CREATE INDEX idx_perf_test_id ON perf_test(id)

EXPLAIN ANALYZE
SELECT * 
FROM perf_test
WHERE reason LIKE 'bc%' and annotation LIKE 'AB%'

CREATE INDEX idx_perf_test_id_reason_annotation ON perf_test(reason, annotation)

EXPLAIN
SELECT * 
FROM perf_test
WHERE reason LIKE 'bc%';

EXPLAIN
SELECT * 
FROM perf_test
WHERE annotation LIKE 'AB%';

CREATE INDEX idx_perf_test_id_annotation ON perf_test(annotation);

EXPLAIN
SELECT * 
FROM perf_test
WHERE LOWER(annotation) LIKE 'ab%';

CREATE INDEX idx_perf_test_annotation_lower ON perf_test(LOWER(annotation));


