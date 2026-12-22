create table tickets (
  id bigint generated always as identity primary key,
  customer text not null,
  issue text not null,
  status text not null default 'open',
  created_at timestamptz default now()
);

insert into tickets (customer, issue) values
  ('Test User A', 'Cannot reset password'),
  ('Test User B', 'Charged twice this month');

alter table tickets enable row level security;
grant select on tickets to anon;
create policy "read demo tickets" on tickets
  for select to anon using (true);
