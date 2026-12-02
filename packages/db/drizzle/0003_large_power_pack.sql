CREATE TYPE "public"."activity_level" AS ENUM('mostly_sitting', 'on_feet', 'physical_work');--> statement-breakpoint
CREATE TYPE "public"."sex" AS ENUM('female', 'male');--> statement-breakpoint
CREATE TABLE "body_profile" (
	"user_id" uuid PRIMARY KEY NOT NULL,
	"height_cm" integer NOT NULL,
	"weight_kg" real NOT NULL,
	"birth_year" integer NOT NULL,
	"sex" "sex" NOT NULL,
	"activity_level" "activity_level" NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "body_profile_height_check" CHECK ("body_profile"."height_cm" between 100 and 250),
	CONSTRAINT "body_profile_weight_check" CHECK ("body_profile"."weight_kg" between 25 and 300)
);
--> statement-breakpoint
ALTER TABLE "body_profile" ADD CONSTRAINT "body_profile_user_id_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE cascade ON UPDATE no action;