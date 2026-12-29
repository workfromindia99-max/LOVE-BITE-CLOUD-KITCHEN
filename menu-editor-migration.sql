-- One-time Supabase migration for editable menu catalogue and website contact email.
alter table public.love_bite_site_settings add column if not exists editable_menu jsonb not null default '{}'::jsonb;
alter table public.love_bite_site_settings add column if not exists site_email text not null default 'workfromindia99@gmail.com';
notify pgrst, 'reload schema';
