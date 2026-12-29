-- Run this one-time migration in Supabase SQL Editor to enable daily photo and price editing for the new menu.
alter table public.love_bite_site_settings add column if not exists editable_menu jsonb not null default '{}'::jsonb;
notify pgrst, 'reload schema';
