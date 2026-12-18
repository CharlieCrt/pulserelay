BEGIN;

CREATE TABLE organisations (
    organisation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name            VARCHAR(100) NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);



CREATE TABLE users (
    user_id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email           VARCHAR(254) UNIQUE NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);


CREATE TABLE memberships (
    user_id         UUID,
    organisation_id UUID,
    role            TEXT CHECK(role IN ('Admin', 'Developer', 'Viewer')) NOT NULL DEFAULT 'Viewer',

    PRIMARY KEY (user_id, organisation_id),
    FOREIGN KEY (user_id)           REFERENCES users         (user_id),
    FOREIGN KEY (organisation_id)   REFERENCES organisations (organisation_id)
);

CREATE TABLE endpoints (
    endpoint_id     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organisation_id UUID NOT NULL REFERENCES organisations (organisation_id),    
    url             TEXT NOT NULL, 
    secret          TEXT NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMIT;