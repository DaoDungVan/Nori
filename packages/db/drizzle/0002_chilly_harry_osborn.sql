CREATE TABLE "mood_log" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"mood" integer NOT NULL,
	"logged_at" timestamp with time zone NOT NULL,
	"note" text,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "mood_log_mood_check" CHECK ("mood_log"."mood" between 1 and 5)
);
--> statement-breakpoint
CREATE TABLE "sleep_log" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" uuid NOT NULL,
	"bed_at" timestamp with time zone NOT NULL,
	"woke_at" timestamp with time zone NOT NULL,
	"quality" integer NOT NULL,
	"created_at" timestamp with time zone DEFAULT now() NOT NULL,
	"updated_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "sleep_log_quality_check" CHECK ("sleep_log"."quality" between 1 and 5),
	CONSTRAINT "sleep_log_order_check" CHECK ("sleep_log"."woke_at" > "sleep_log"."bed_at")
);
--> statement-breakpoint
ALTER TABLE "mood_log" ADD CONSTRAINT "mood_log_user_id_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "sleep_log" ADD CONSTRAINT "sleep_log_user_id_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."user"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "mood_log_user_time_idx" ON "mood_log" USING btree ("user_id","logged_at");--> statement-breakpoint
CREATE INDEX "sleep_log_user_time_idx" ON "sleep_log" USING btree ("user_id","woke_at");