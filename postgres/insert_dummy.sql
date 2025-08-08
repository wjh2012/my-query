TRUNCATE TABLE ocr_record RESTART IDENTITY;

-- 1. UNLOGGED 테이블로 변경
ALTER TABLE ocr_record SET UNLOGGED;

-- 2. 인덱스와 제약조건 제거
DROP INDEX IF EXISTS ix_ocr_record_response_time;
ALTER TABLE ocr_record DROP CONSTRAINT ocr_record_gid_key;

-- 3. 대량 입력 한 번에
DO $$
    DECLARE
        batch_start INT := 1;
        batch_size  INT := 200000; -- 20만 건씩
    BEGIN
        WHILE batch_start <= 2000000 LOOP
                INSERT INTO ocr_record (gid, request_time, response_time, success, path, ocr_result)
                SELECT
                    gen_random_uuid(),
                    NOW() - (random() * INTERVAL '30 days'),
                    NOW(),
                    (random() > 0.1),
                    '/dummy/path/' || gs::text || '.png',
                    jsonb_build_object('text', repeat('abcdefghijklmnopqrstuvwxyz', 1000))
                FROM generate_series(batch_start, batch_start + batch_size - 1) AS gs;

                COMMIT; -- 배치 단위로 커밋
                batch_start := batch_start + batch_size;
            END LOOP;
    END$$;

-- 4. 끝나고 다시 원상복구
ALTER TABLE ocr_record SET LOGGED;
ALTER TABLE ocr_record ADD CONSTRAINT ocr_record_gid_key UNIQUE (gid);
CREATE INDEX ix_ocr_record_response_time ON ocr_record (response_time);