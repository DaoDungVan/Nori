CREATE TABLE "meal_photo" (
	"meal_id" uuid PRIMARY KEY NOT NULL,
	"user_id" uuid NOT NULL,
	"image_base64" text NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "meal_photo_size_check" CHECK (char_length("meal_photo"."image_base64") <= 2800000)
);
--> statement-breakpoint
ALTER TABLE "meal_photo" ADD CONSTRAINT "meal_photo_meal_id_meal_log_id_fk" FOREIGN KEY ("meal_id") REFERENCES "public"."meal_log"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "meal_photo" ADD CONSTRAINT "meal_photo_user_id_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "meal_photo_user_idx" ON "meal_photo" USING btree ("user_id");