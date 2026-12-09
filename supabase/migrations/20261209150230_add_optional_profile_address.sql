-- Optional address field for the Google-first profile setup flow.
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS address text;
