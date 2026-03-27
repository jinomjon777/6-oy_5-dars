----------------------homework------------------------------
CREATE TABLE "contacts"(
    "id" CHAR(255) NOT NULL,
    "partner_id" CHAR(255) NOT NULL,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "notes" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_by" CHAR(255) NOT NULL
);
ALTER TABLE
    "contacts" ADD PRIMARY KEY("id");
CREATE TABLE "sponsrs"(
    "id" CHAR(255) NOT NULL,
    "group_id" CHAR(255) NOT NULL,
    "partner_id" CHAR(255) NOT NULL,
    "sponsor_pack_id" CHAR(255) NOT NULL,
    "contact_id" CHAR(255) NULL,
    "start" DATE NOT NULL,
    "finish" DATE NOT NULL,
    "paid" DATE NULL,
    "price" DOUBLE PRECISION NOT NULL
);
ALTER TABLE
    "sponsrs" ADD PRIMARY KEY("id");
CREATE TABLE "venues"(
    "id" CHAR(255) NOT NULL,
    "partner_id" CHAR(255) NOT NULL,
    "contact_id" CHAR(255) NULL,
    "address" VARCHAR(255) NOT NULL,
    "address_lat" DOUBLE PRECISION NULL
);
ALTER TABLE
    "venues" ADD PRIMARY KEY("id");
CREATE TABLE "partners"(
    "id" CHAR(255) NOT NULL,
    "group_id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "notes" VARCHAR(255) NOT NULL,
    "description" VARCHAR(255) NULL,
    "logo" VARCHAR(255) NOT NULL,
    "social_facebook" VARCHAR(255) NULL,
    "social_instagram" VARCHAR(255) NULL,
    "social_twitter" VARCHAR(255) NULL,
    "social_linkedin" VARCHAR(255) NULL,
    "social_youtube" VARCHAR(255) NULL,
    "social_meetup" VARCHAR(255) NULL,
    "social_aventbrite" VARCHAR(255) NULL,
    "social_slack" VARCHAR(255) NULL,
    "social_discord" VARCHAR(255) NULL,
    "social_github" VARCHAR(255) NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_by" CHAR(255) NOT NULL
);
ALTER TABLE
    "partners" ADD PRIMARY KEY("id");
CREATE TABLE "sponsor_packs"(
    "id" CHAR(255) NOT NULL,
    "group_id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" VARCHAR(255) NOT NULL,
    "price" VARCHAR(255) NULL
);
ALTER TABLE
    "sponsor_packs" ADD PRIMARY KEY("id");
CREATE TABLE "users"(
    "id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "status" VARCHAR(255) NOT NULL,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "email_validated" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "email_validation_before_login" BOOLEAN NOT NULL DEFAULT TRUE,
    "avatar" VARCHAR(255) NOT NULL,
    "bio" VARCHAR(255) NULL,
    "company" VARCHAR(255) NULL,
    "location" VARCHAR(255) NULL,
    "phone" VARCHAR(255) NULL,
    "website" VARCHAR(255) NULL,
    "social_facebook" VARCHAR(255) NULL,
    "social_instagram" VARCHAR(255) NULL,
    "social_teitter" VARCHAR(255) NULL,
    "social_linkedin" VARCHAR(255) NULL,
    "social_youtube" VARCHAR(255) NULL,
    "social_meetup" VARCHAR(255) NULL,
    "social_eventbrite" VARCHAR(255) NULL,
    "social_slack" VARCHAR(255) NULL,
    "social_discord" VARCHAR(255) NULL,
    "social_github" VARCHAR(255) NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "update_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "title" VARCHAR(255) NULL,
    "mentoring" VARCHAR(255) NULL
);
ALTER TABLE
    "users" ADD PRIMARY KEY("id");
CREATE TABLE "groups"(
    "id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "logo" VARCHAR(255) NULL,
    "banner" VARCHAR(255) NULL,
    "contact" VARCHAR(255) NULL,
    "website" VARCHAR(255) NULL,
    "description" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255) NULL,
    "location_lat" DOUBLE PRECISION NULL
);
ALTER TABLE
    "groups" ADD PRIMARY KEY("id");
CREATE TABLE "logIns"(
    "provider_id" VARCHAR(255) NOT NULL,
    "provider_key" VARCHAR(255) NOT NULL,
    "user_id" CHAR(255) NOT NULL
);
ALTER TABLE
    "logIns" ADD PRIMARY KEY("provider_id");
CREATE TABLE "cfps"(
    "id" CHAR(255) NOT NULL,
    "group_id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "begin" TIMESTAMP(0) WITHOUT TIME ZONE NULL,
    "close" TIMESTAMP(0) WITHOUT TIME ZONE NULL,
    "description" VARCHAR(255) NOT NULL,
    "tags" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_by" CHAR(255) NOT NULL
);
ALTER TABLE
    "cfps" ADD PRIMARY KEY("id");
CREATE TABLE "events"(
    "id" CHAR(255) NOT NULL,
    "group_id" CHAR(255) NOT NULL,
    "cfp_id" CHAR(255) NULL,
    "slug" VARCHAR(255) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "start" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "max_attendee" INTEGER NULL,
    "allow_rspv" BOOLEAN NOT NULL,
    "description" VARCHAR(255) NOT NULL,
    "orga_notes" VARCHAR(255) NOT NULL,
    "orga_notes_updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "orga_notes_updated_by" CHAR(255) NOT NULL,
    "venue" CHAR(255) NULL,
    "talks" VARCHAR(255) NOT NULL,
    "tags" VARCHAR(255) NOT NULL,
    "published" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "meetupgroup" VARCHAR(255) NULL,
    "meetupevent" BIGINT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_by" CHAR(255) NOT NULL,
    "kind" VARCHAR(255) NULL
);
ALTER TABLE
    "events" ADD PRIMARY KEY("id");
CREATE TABLE "event_rsvps"(
    "event_id" CHAR(255) NOT NULL,
    "user_id" CHAR(255) NOT NULL,
    "answer" VARCHAR(255) NOT NULL,
    "answered_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "event_rsvps" ADD PRIMARY KEY("event_id");
CREATE TABLE "proposals"(
    "id" CHAR(255) NOT NULL,
    "talk_id" CHAR(255) NOT NULL,
    "cfp_id" CHAR(255) NOT NULL,
    "event_id" CHAR(255) NULL,
    "status" VARCHAR(255) NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "duration" BIGINT NOT NULL,
    "description" VARCHAR(255) NOT NULL,
    "speakers" VARCHAR(255) NOT NULL,
    "slides" VARCHAR(255) NULL,
    "video" VARCHAR(255) NULL,
    "tags" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updates_by" CHAR(255) NOT NULL,
    "orga_tags" VARCHAR(255) NULL,
    "massege" VARCHAR(255) NULL
);
ALTER TABLE
    "proposals" ADD PRIMARY KEY("id");
CREATE TABLE "proposal_retings"(
    "proposal_id" CHAR(255) NOT NULL,
    "grade" INTEGER NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL
);
ALTER TABLE
    "proposal_retings" ADD PRIMARY KEY("proposal_id");
CREATE TABLE "comments"(
    "event_id" CHAR(255) NULL,
    "proposal_id" CHAR(255) NULL,
    "id" CHAR(255) NOT NULL,
    "kind" VARCHAR(255) NOT NULL,
    "answers" CHAR(255) NULL,
    "text" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL
);
CREATE INDEX "comments_event_id_index" ON
    "comments"("event_id");
CREATE INDEX "comments_proposal_id_index" ON
    "comments"("proposal_id");
CREATE TABLE "talks"(
    "id" CHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "status" VARCHAR(255) NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "duration" BIGINT NOT NULL,
    "description" VARCHAR(255) NOT NULL,
    "speakers" VARCHAR(255) NOT NULL,
    "slides" VARCHAR(255) NULL,
    "video" VARCHAR(255) NULL,
    "tags" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "created_by" CHAR(255) NOT NULL,
    "updated_by" CHAR(255) NOT NULL,
    "message" VARCHAR(255) NULL
);
ALTER TABLE
    "talks" ADD PRIMARY KEY("id");
ALTER TABLE
    "cfps" ADD CONSTRAINT "cfps_updated_by_foreign" FOREIGN KEY("updated_by") REFERENCES "users"("id");
ALTER TABLE
    "talks" ADD CONSTRAINT "talks_speakers_foreign" FOREIGN KEY("speakers") REFERENCES "users"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_speakers_foreign" FOREIGN KEY("speakers") REFERENCES "users"("id");
ALTER TABLE
    "comments" ADD CONSTRAINT "comments_proposal_id_foreign" FOREIGN KEY("proposal_id") REFERENCES "proposals"("id");
ALTER TABLE
    "event_rsvps" ADD CONSTRAINT "event_rsvps_event_id_foreign" FOREIGN KEY("event_id") REFERENCES "events"("id");
ALTER TABLE
    "logIns" ADD CONSTRAINT "logins_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_event_id_foreign" FOREIGN KEY("event_id") REFERENCES "events"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_cfp_id_foreign" FOREIGN KEY("cfp_id") REFERENCES "cfps"("id");
ALTER TABLE
    "venues" ADD CONSTRAINT "venues_contact_id_foreign" FOREIGN KEY("contact_id") REFERENCES "contacts"("id");
ALTER TABLE
    "sponsrs" ADD CONSTRAINT "sponsrs_id_foreign" FOREIGN KEY("id") REFERENCES "groups"("id");
ALTER TABLE
    "cfps" ADD CONSTRAINT "cfps_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "contacts" ADD CONSTRAINT "contacts_partner_id_foreign" FOREIGN KEY("partner_id") REFERENCES "partners"("id");
ALTER TABLE
    "contacts" ADD CONSTRAINT "contacts_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "proposal_retings" ADD CONSTRAINT "proposal_retings_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "events" ADD CONSTRAINT "events_updated_by_foreign" FOREIGN KEY("updated_by") REFERENCES "users"("id");
ALTER TABLE
    "sponsrs" ADD CONSTRAINT "sponsrs_contact_id_foreign" FOREIGN KEY("contact_id") REFERENCES "contacts"("id");
ALTER TABLE
    "events" ADD CONSTRAINT "events_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "partners" ADD CONSTRAINT "partners_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "talks" ADD CONSTRAINT "talks_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "events" ADD CONSTRAINT "events_group_id_foreign" FOREIGN KEY("group_id") REFERENCES "groups"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "comments" ADD CONSTRAINT "comments_event_id_foreign" FOREIGN KEY("event_id") REFERENCES "events"("id");
ALTER TABLE
    "partners" ADD CONSTRAINT "partners_group_id_foreign" FOREIGN KEY("group_id") REFERENCES "groups"("id");
ALTER TABLE
    "event_rsvps" ADD CONSTRAINT "event_rsvps_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");
ALTER TABLE
    "talks" ADD CONSTRAINT "talks_updated_by_foreign" FOREIGN KEY("updated_by") REFERENCES "users"("id");
ALTER TABLE
    "cfps" ADD CONSTRAINT "cfps_group_id_foreign" FOREIGN KEY("group_id") REFERENCES "groups"("id");
ALTER TABLE
    "proposal_retings" ADD CONSTRAINT "proposal_retings_proposal_id_foreign" FOREIGN KEY("proposal_id") REFERENCES "proposals"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_updates_by_foreign" FOREIGN KEY("updates_by") REFERENCES "users"("id");
ALTER TABLE
    "sponsrs" ADD CONSTRAINT "sponsrs_partner_id_foreign" FOREIGN KEY("partner_id") REFERENCES "partners"("id");
ALTER TABLE
    "contacts" ADD CONSTRAINT "contacts_updated_by_foreign" FOREIGN KEY("updated_by") REFERENCES "users"("id");
ALTER TABLE
    "events" ADD CONSTRAINT "events_orga_notes_updated_by_foreign" FOREIGN KEY("orga_notes_updated_by") REFERENCES "users"("id");
ALTER TABLE
    "partners" ADD CONSTRAINT "partners_updated_by_foreign" FOREIGN KEY("updated_by") REFERENCES "users"("id");
ALTER TABLE
    "proposals" ADD CONSTRAINT "proposals_talk_id_foreign" FOREIGN KEY("talk_id") REFERENCES "talks"("id");
ALTER TABLE
    "events" ADD CONSTRAINT "events_cfp_id_foreign" FOREIGN KEY("cfp_id") REFERENCES "cfps"("id");
ALTER TABLE
    "comments" ADD CONSTRAINT "comments_created_by_foreign" FOREIGN KEY("created_by") REFERENCES "users"("id");
ALTER TABLE
    "sponsor_packs" ADD CONSTRAINT "sponsor_packs_group_id_foreign" FOREIGN KEY("group_id") REFERENCES "groups"("id");
ALTER TABLE
    "venues" ADD CONSTRAINT "venues_partner_id_foreign" FOREIGN KEY("partner_id") REFERENCES "partners"("id");


----------------------amaliyot--------------------------

CREATE TABLE "passwod_resets"(
    "email" VARCHAR(255) NOT NULL,
    "token" VARCHAR(255) NOT NULL,
    "created_at" DATE NOT NULL
);
ALTER TABLE
    "passwod_resets" ADD PRIMARY KEY("email");
CREATE TABLE "sittings"(
    "key" VARCHAR(255) NOT NULL,
    "velue" TEXT NOT NULL
);
ALTER TABLE
    "sittings" ADD PRIMARY KEY("key");
CREATE TABLE "alboms"(
    "id" INTEGER NOT NULL,
    "artist_id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "cover" VARCHAR(255) NOT NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "alboms" ADD PRIMARY KEY("id");
CREATE TABLE "users"(
    "id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "is_admin" BOOLEAN NOT NULL DEFAULT FALSE,
    "preferences" TEXT NULL,
    "remember_token" VARCHAR(255) NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "users" ADD PRIMARY KEY("id");
CREATE TABLE "interections"(
    "id" BIGINT NOT NULL,
    "user_id" INTEGER NOT NULL,
    "song_id" VARCHAR(255) NOT NULL,
    "liked" SMALLINT NOT NULL,
    "play_count" INTEGER NOT NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "interections" ADD PRIMARY KEY("id");
CREATE TABLE "artists"(
    "id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "image" VARCHAR(255) NOT NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "artists" ADD PRIMARY KEY("id");
CREATE TABLE "playlist"(
    "id" INTEGER NOT NULL,
    "user_id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "rules" TEXT NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "playlist" ADD PRIMARY KEY("id");
CREATE TABLE "songs"(
    "id" VARCHAR(255) NOT NULL,
    "albom_id" INTEGER NOT NULL,
    "artist_id" INTEGER NULL,
    "title" VARCHAR(255) NOT NULL,
    "length" DOUBLE PRECISION NOT NULL,
    "track" INTEGER NULL,
    "lyrics" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "mtime" INTEGER NOT NULL,
    "created_at" DATE NOT NULL,
    "updated_at" DATE NOT NULL
);
ALTER TABLE
    "songs" ADD PRIMARY KEY("id");
CREATE TABLE "playlist_song"(
    "id" INTEGER NOT NULL,
    "playlist_id" INTEGER NOT NULL,
    "song_id" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "playlist_song" ADD PRIMARY KEY("id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_albom_id_foreign" FOREIGN KEY("albom_id") REFERENCES "alboms"("id");
ALTER TABLE
    "interections" ADD CONSTRAINT "interections_song_id_foreign" FOREIGN KEY("song_id") REFERENCES "songs"("id");
ALTER TABLE
    "playlist_song" ADD CONSTRAINT "playlist_song_playlist_id_foreign" FOREIGN KEY("playlist_id") REFERENCES "playlist"("id");
ALTER TABLE
    "interections" ADD CONSTRAINT "interections_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_id_foreign" FOREIGN KEY("id") REFERENCES "playlist_song"("song_id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_artist_id_foreign" FOREIGN KEY("artist_id") REFERENCES "artists"("name");
ALTER TABLE
    "playlist" ADD CONSTRAINT "playlist_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");