
BEGIN;

-- Create Index
CREATE INDEX endpoints_organisation_id_idx   ON endpoints   (organisation_id);
CREATE INDEX memberships_organisation_id_idx ON memberships (organisation_id);


-- ENABLE / FORCE RLS so that the table owner can't bypass RLS. (superusers still can, so the app will use pulserelay_app.)
ALTER TABLE endpoints       ENABLE ROW LEVEL SECURITY;
ALTER TABLE endpoints       FORCE  ROW LEVEL SECURITY;
ALTER TABLE organisations   ENABLE ROW LEVEL SECURITY;
ALTER TABLE organisations   FORCE  ROW LEVEL SECURITY;
ALTER TABLE memberships     ENABLE ROW LEVEL SECURITY;
ALTER TABLE memberships     FORCE  ROW LEVEL SECURITY;


-- Creating a policy for each table (endpoints, memberships, organisations) to enforce RLS
-- This is achieved by ensuring that the user can only select/insert/update/delete rows belonging to the current organisation (app.org_id)
CREATE POLICY tenant_isolation
    ON endpoints
    USING (
        organisation_id = current_setting('app.org_id', true)::uuid
        );

CREATE POLICY tenant_isolation
    ON memberships
    USING (
        organisation_id = current_setting('app.org_id', true)::uuid
        );

CREATE POLICY tenant_isolation
    ON organisations
    USING (
        organisation_id = current_setting('app.org_id', true)::uuid
        );

COMMIT;
