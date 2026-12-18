BEGIN;

CREATE ROLE pulserelay_app LOGIN;
GRANT SELECT, INSERT, UPDATE, DELETE ON organisations, users, memberships, endpoints TO pulserelay_app;

COMMIT;