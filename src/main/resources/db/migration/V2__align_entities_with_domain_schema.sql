DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'users'
          AND column_name = 'number'
    ) THEN
        ALTER TABLE users RENAME COLUMN number TO phone_number;
    END IF;
END $$;

ALTER TABLE users
    ALTER COLUMN username SET NOT NULL,
    ADD COLUMN IF NOT EXISTS role VARCHAR(32) NOT NULL DEFAULT 'STUDENT',
    ADD COLUMN IF NOT EXISTS total_points INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'event'
          AND column_name = 'start_date'
    ) THEN
        ALTER TABLE event RENAME COLUMN start_date TO start_date_time;
    END IF;
END $$;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'event'
          AND column_name = 'end_date'
    ) THEN
        ALTER TABLE event RENAME COLUMN end_date TO end_date_time;
    END IF;
END $$;

UPDATE event
SET created_at = CURRENT_TIMESTAMP
WHERE created_at IS NULL;

UPDATE event
SET updated_at = CURRENT_TIMESTAMP
WHERE updated_at IS NULL;

UPDATE event
SET status = 'DRAFT'
WHERE status IS NULL;

ALTER TABLE event
    ALTER COLUMN status SET DEFAULT 'DRAFT',
    ALTER COLUMN status SET NOT NULL,
    ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN created_at SET NOT NULL,
    ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN updated_at SET NOT NULL;

ALTER TABLE participations
    ADD COLUMN IF NOT EXISTS user_id BIGINT,
    ADD COLUMN IF NOT EXISTS event_id BIGINT,
    ADD COLUMN IF NOT EXISTS status VARCHAR(32) NOT NULL DEFAULT 'REGISTERED',
    ADD COLUMN IF NOT EXISTS points_earned INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ADD COLUMN IF NOT EXISTS attendance_confirmed_at TIMESTAMP;

ALTER TABLE participations
    ADD CONSTRAINT fk_participations_user
        FOREIGN KEY (user_id) REFERENCES users (id),
    ADD CONSTRAINT fk_participations_event
        FOREIGN KEY (event_id) REFERENCES event (id);

ALTER TABLE participations
    ALTER COLUMN user_id SET NOT NULL,
    ALTER COLUMN event_id SET NOT NULL;

ALTER TABLE participations
    ADD CONSTRAINT uk_participations_user_event UNIQUE (user_id, event_id);

ALTER TABLE rating_history
    ADD COLUMN IF NOT EXISTS created_by BIGINT;

UPDATE rating_history
SET created_at = CURRENT_TIMESTAMP
WHERE created_at IS NULL;

ALTER TABLE rating_history
    ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN created_at SET NOT NULL,
    ADD CONSTRAINT fk_rating_history_created_by
        FOREIGN KEY (created_by) REFERENCES users (id);

CREATE INDEX IF NOT EXISTS idx_participations_event_id
    ON participations (event_id);

CREATE INDEX IF NOT EXISTS idx_rating_history_user_id
    ON rating_history (user_id);

CREATE INDEX IF NOT EXISTS idx_rating_history_participation_id
    ON rating_history (participation_id);

CREATE INDEX IF NOT EXISTS idx_rating_history_created_by
    ON rating_history (created_by);
