-- songTitle,artistName,year,timestamp_seconds,duration_seconds,enteredOn

CREATE TABLE IF NOT EXISTS samples (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    songTitle text NOT NULL, 
    artistName text UNIQUE NOT NULL,
    year SMALLINT NOT NULL CHECK (event_year BETWEEN 1800 AND 2100),
    timestamp_seconds INTEGER NOT NULL CHECK (timestamp_seconds >= 0),
    duration_seconds INTEGER NOTNULL CHECK (duration_seconds >= 0),
    created_at timestamptz NOT NULL DEFAULT now()
);

