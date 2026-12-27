-- KIRANA FARMING LIFE - skema Supabase. Jalankan di SQL Editor.
-- Jangan pernah menaruh service_role key di frontend. Pakai anon/publishable key saja.

create table if not exists profiles(
  id uuid primary key references auth.users on delete cascade,
  username text unique not null check (char_length(username) between 3 and 20),
  avatar text default '👧',
  created_at timestamptz default now());
create table if not exists farms(
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now());
create table if not exists friendships(
  id bigint generated always as identity primary key,
  requester uuid not null references auth.users on delete cascade,
  addressee uuid not null references auth.users on delete cascade,
  status text not null default 'pending' check (status in ('pending','accepted','blocked')),
  created_at timestamptz default now(),
  unique(requester,addressee), check (requester<>addressee));
create table if not exists gifts(
  id bigint generated always as identity primary key,
  sender uuid not null references auth.users on delete cascade,
  receiver uuid not null references auth.users on delete cascade,
  item text not null, qty int not null check (qty between 1 and 100),
  claimed boolean default false, created_at timestamptz default now());
create table if not exists leaderboard(
  user_id uuid primary key references auth.users on delete cascade,
  username text not null, level int not null default 1, coins bigint not null default 0,
  updated_at timestamptz default now());
create table if not exists achievements(
  user_id uuid references auth.users on delete cascade,
  code text not null, unlocked_at timestamptz default now(),
  primary key(user_id,code));
create table if not exists online_events(
  id bigint generated always as identity primary key,
  title text not null, description text,
  starts_at timestamptz not null, ends_at timestamptz not null, reward jsonb);

alter table profiles enable row level security;
alter table farms enable row level security;
alter table friendships enable row level security;
alter table gifts enable row level security;
alter table leaderboard enable row level security;
alter table achievements enable row level security;
alter table online_events enable row level security;

-- profiles: semua pemain login bisa melihat, hanya pemilik yang menulis
create policy "profiles_read" on profiles for select to authenticated using (true);
create policy "profiles_insert" on profiles for insert to authenticated with check (auth.uid()=id);
create policy "profiles_update" on profiles for update to authenticated using (auth.uid()=id) with check (auth.uid()=id);

-- farms: pemilik penuh; teman (status accepted) hanya boleh membaca
create policy "farms_own" on farms for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "farms_friends_read" on farms for select to authenticated using (exists(
  select 1 from friendships f where f.status='accepted' and
  ((f.requester=auth.uid() and f.addressee=farms.user_id) or (f.addressee=auth.uid() and f.requester=farms.user_id))));

-- friendships
create policy "fr_read" on friendships for select to authenticated using (auth.uid() in (requester,addressee));
create policy "fr_insert" on friendships for insert to authenticated with check (auth.uid()=requester);
create policy "fr_accept" on friendships for update to authenticated using (auth.uid()=addressee) with check (auth.uid()=addressee);
create policy "fr_delete" on friendships for delete to authenticated using (auth.uid() in (requester,addressee));

-- gifts
create policy "gift_read" on gifts for select to authenticated using (auth.uid() in (sender,receiver));
create policy "gift_send" on gifts for insert to authenticated with check (auth.uid()=sender);
create policy "gift_claim" on gifts for update to authenticated using (auth.uid()=receiver) with check (auth.uid()=receiver);

-- leaderboard: publik untuk pemain login, tulis hanya baris sendiri
create policy "lb_read" on leaderboard for select to authenticated using (true);
create policy "lb_insert" on leaderboard for insert to authenticated with check (auth.uid()=user_id);
create policy "lb_update" on leaderboard for update to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);

-- achievements & event
create policy "ach_read" on achievements for select to authenticated using (auth.uid()=user_id);
create policy "ach_insert" on achievements for insert to authenticated with check (auth.uid()=user_id);
create policy "ev_read" on online_events for select to anon, authenticated using (true);
