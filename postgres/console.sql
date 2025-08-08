-- 처음 페이지
EXPLAIN ANALYZE
SELECT * FROM ocr_record
ORDER BY id
LIMIT 10;

-- 중간 페이지 1
EXPLAIN ANALYZE
SELECT * FROM ocr_record
ORDER BY id
OFFSET 1200000 LIMIT 10;

-- 중간 페이지 2
EXPLAIN ANALYZE
SELECT * FROM ocr_record
ORDER BY id
OFFSET 1500000 LIMIT 10;

-- 끝쪽 페이지
EXPLAIN ANALYZE
SELECT * FROM ocr_record
ORDER BY id
OFFSET 1800000 LIMIT 10;

-- 인덱스 테스트
EXPLAIN ANALYZE
SELECT * FROM ocr_record
ORDER BY response_time
OFFSET 1800000 LIMIT 10;


-- 커버링 인덱스 테스트1
EXPLAIN ANALYZE
SELECT id, response_time
FROM ocr_record
ORDER BY id
OFFSET 1800000 LIMIT 10;

-- 커버링 인덱스 테스트2
EXPLAIN ANALYZE
SELECT id, response_time
FROM ocr_record
ORDER BY response_time
OFFSET 1800000 LIMIT 10;

-- 커버링 인덱스 테스트3
EXPLAIN ANALYZE
SELECT id, response_time
FROM ocr_record
ORDER BY id, response_time
OFFSET 1800000 LIMIT 10;