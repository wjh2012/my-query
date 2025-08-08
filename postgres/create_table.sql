CREATE TABLE ocr_record (
                            id SERIAL PRIMARY KEY,
                            gid UUID NOT NULL UNIQUE,
                            request_time TIMESTAMP WITHOUT TIME ZONE NOT NULL,
                            response_time TIMESTAMP WITHOUT TIME ZONE NOT NULL,
                            success BOOLEAN NOT NULL,
                            path VARCHAR NOT NULL,
                            ocr_result JSON NOT NULL
);

CREATE INDEX CONCURRENTLY idx_ocr_record_id_incl_resp_time
    ON ocr_record (id) INCLUDE (response_time);

CREATE INDEX CONCURRENTLY idx_ocr_record_resp_time_incl_id
    ON ocr_record (response_time) INCLUDE (id);

CREATE INDEX CONCURRENTLY idx_ocr_id_resp
    ON ocr_record (id, response_time);