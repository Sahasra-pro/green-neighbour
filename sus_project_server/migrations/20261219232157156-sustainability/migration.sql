BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sustainability_activity" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "description" text,
    "photoPath" text,
    "pointsAwarded" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "sustainability_activity_auth_user_created_idx" ON "sustainability_activity" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sustainability_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "points" bigint NOT NULL DEFAULT 0,
    "activityCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "sustainability_profile_auth_user_id_unique_idx" ON "sustainability_profile" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sustainability_reward" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "pointsRequired" bigint NOT NULL,
    "earnedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "sustainability_reward_user_code_unique_idx" ON "sustainability_reward" USING btree ("authUserId", "code");


--
-- MIGRATION VERSION FOR sus_project
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('sus_project', '20261219232157156-sustainability', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219232157156-sustainability', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
