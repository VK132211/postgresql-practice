DROP TABLE IF EXISTS basics.app_events;

CREATE TABLE basics.app_events(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    event_name TEXT NOT NULL,

    metadata JSONB DEFAULT '{}'::jsonb,

    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.app_events (event_name, metadata) VALUES ('Event 1', '{"key": "value1"}'), ('Event 2', '{"key": "value2"}'), ('Event 3', '{"key": "value3"}');

SELECT * FROM basics.app_events;

SELECT event_name, metadata ->> 'key' AS key
FROM basics.app_events
WHERE metadata ? 'key';