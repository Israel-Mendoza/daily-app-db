CREATE TABLE tasks
(
    id         SERIAL PRIMARY KEY,
    title      VARCHAR(255) NOT NULL,
    status     VARCHAR(50)  NOT NULL DEFAULT 'TODO',
    created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_status_check CHECK (status IN ('TODO', 'IN_PROGRESS', 'BLOCKED', 'DONE', 'CANCELED'))
);

CREATE TABLE sub_tasks
(
    id           SERIAL PRIMARY KEY,
    task_id      INTEGER REFERENCES tasks (id) ON DELETE CASCADE,
    title        VARCHAR(255) NOT NULL,
    created_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN      NOT NULL DEFAULT FALSE
);

CREATE TABLE blockers
(
    id          SERIAL PRIMARY KEY,
    task_id     INTEGER REFERENCES tasks (id) ON DELETE CASCADE,
    sub_task_id INTEGER   REFERENCES sub_tasks (id) ON DELETE SET NULL,
    reason      TEXT      NOT NULL,
    is_resolved BOOLEAN            DEFAULT FALSE,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_notes
(
    id          SERIAL PRIMARY KEY,
    task_id     INTEGER REFERENCES tasks (id) ON DELETE CASCADE,
    sub_task_id INTEGER     REFERENCES sub_tasks (id) ON DELETE SET NULL,
    content     TEXT        NOT NULL,
    category    VARCHAR(50) NOT NULL DEFAULT 'GENERAL',
    created_at  TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_notes_category_check CHECK (category IN
                                                ('GENERAL', 'LEARNING', 'LINKS', 'IDEAS', 'DECISION', 'ISSUES'))
);

CREATE TABLE daily_sessions
(
    id               SERIAL PRIMARY KEY,
    session_date     DATE      NOT NULL,
    raw_notes_blob   TEXT      NOT NULL,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    generated_script TEXT      NOT NULL
);