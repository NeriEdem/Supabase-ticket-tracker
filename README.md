# Supabase-ticket-tracker
# Support Ticket Tracker (Supabase)

A small project to learn Supabase: a Postgres table of demo
support tickets, read through the REST API with Python.

## What I built
- A `tickets` table with made-up data (`schema.sql`)
- Row Level Security, with a policy that lets public visitors read
- A Python script that fetches the tickets (`tickets.py`)

## Run it
1. Run `schema.sql` in the Supabase SQL Editor
2. Add your project URL and publishable key to `tickets.py`
3. `pip install requests`, then `python tickets.py`

## What went wrong and how I fixed it
Python could not find `tickets.py` because the file had never
been saved. I searched with `dir /s /b`, then created it from
the folder I was running it in.

## Security note
The publishable key is safe to use in public code only when
access rules are set correctly. Secret keys are never shared.
