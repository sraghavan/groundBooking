-- Standard slots go from six to four: Morning 8–12, Afternoon 12–4, Day Night 4–8, Night 8–12.
-- Late morning (10–2) and Evening (6–10) are switched off (not deleted: bookings keep their own times).
-- A saved six-slot standard set is dropped so the new default applies.
UPDATE "orgs" SET "settings" = "settings" - 'standardSlots'
  WHERE "settings"->'standardSlots' @> '[{"name":"Late morning"}]'::jsonb;
--> statement-breakpoint
-- Old 2–6 pm "Afternoon" (from the Excel layout) is renamed so the name is free for 12–4.
UPDATE "slot_templates" SET "name" = 'Mid afternoon', "active" = false
  WHERE lower("name") = 'afternoon' AND "start_time" = '14:00' AND "end_time" = '18:00';
--> statement-breakpoint
UPDATE "slot_templates" SET "active" = false
  WHERE lower("name") IN ('late morning', 'evening') AND "active";
--> statement-breakpoint
UPDATE "slot_templates" SET "name" = 'Afternoon', "sort_order" = 1
  WHERE lower("name") = 'second' AND "start_time" = '12:00' AND "end_time" = '16:00';
--> statement-breakpoint
UPDATE "slot_templates" SET "name" = 'Day Night', "sort_order" = 2
  WHERE lower("name") = 'day-night' AND "start_time" = '16:00' AND "end_time" = '20:00';
--> statement-breakpoint
UPDATE "slot_templates" SET "sort_order" = 0
  WHERE lower("name") = 'morning' AND "start_time" = '08:00' AND "end_time" = '12:00';
--> statement-breakpoint
UPDATE "slot_templates" SET "sort_order" = 3
  WHERE lower("name") = 'night' AND "start_time" = '20:00' AND "end_time" = '24:00';
