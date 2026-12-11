create extension if not exists pgcrypto;
create table if not exists public.profiles(id uuid primary key references auth.users(id) on delete cascade,username text unique,display_name text not null default '',avatar_url text,created_at timestamptz not null default now());
create table if not exists public.conversations(id uuid primary key default gen_random_uuid(),title text,is_group boolean not null default false,is_channel boolean not null default false,created_by uuid references auth.users(id) on delete set null,updated_at timestamptz not null default now(),created_at timestamptz not null default now());
create table if not exists public.conversation_members(conversation_id uuid references public.conversations(id) on delete cascade,user_id uuid references auth.users(id) on delete cascade,role text not null default 'member' check(role in('owner','admin','member')),joined_at timestamptz not null default now(),primary key(conversation_id,user_id));
create table if not exists public.messages(id uuid primary key default gen_random_uuid(),conversation_id uuid not null references public.conversations(id) on delete cascade,sender_id uuid not null references auth.users(id) on delete cascade,body text not null check(char_length(body)<=10000),created_at timestamptz not null default now());
create index if not exists messages_conversation_created on public.messages(conversation_id,created_at);
alter table public.profiles enable row level security; alter table public.conversations enable row level security; alter table public.conversation_members enable row level security; alter table public.messages enable row level security;
create policy "profiles signed-in read" on public.profiles for select to authenticated using(true);
create policy "own profile write" on public.profiles for all to authenticated using(auth.uid()=id) with check(auth.uid()=id);
create policy "conversation members read" on public.conversations for select to authenticated using(exists(select 1 from public.conversation_members m where m.conversation_id=id and m.user_id=auth.uid()));
create policy "signed-in create conversation" on public.conversations for insert to authenticated with check(created_by=auth.uid());
create policy "members see membership" on public.conversation_members for select to authenticated using(user_id=auth.uid() or exists(select 1 from public.conversation_members x where x.conversation_id=conversation_id and x.user_id=auth.uid()));
create policy "join self" on public.conversation_members for insert to authenticated with check(user_id=auth.uid());
create policy "members read messages" on public.messages for select to authenticated using(exists(select 1 from public.conversation_members m where m.conversation_id=conversation_id and m.user_id=auth.uid()));
create policy "members send messages" on public.messages for insert to authenticated with check(sender_id=auth.uid() and exists(select 1 from public.conversation_members m where m.conversation_id=conversation_id and m.user_id=auth.uid()));
-- Storage: create a PRIVATE bucket named chat-media in Dashboard. Add object policies so only conversation members can read/write their files.
-- Enable Realtime on public.messages in Dashboard > Database > Publications.
-- Production hardening still required: invite/join workflows, channel posting roles, moderation, rate limiting, data retention and account deletion.
