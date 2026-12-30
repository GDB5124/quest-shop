-- 우리집 퀘스트 탐험대: 기기 연동 저장소
-- Supabase 대시보드 → SQL Editor에 전체를 붙여 넣고 Run을 누르세요. 여러 번 실행해도 괜찮습니다.
-- v가 null인 행은 '지워진 항목'이라는 표시입니다. 다른 기기도 지울 수 있도록 남겨 둡니다.

create table if not exists public.quest_items (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  k text not null check (char_length(k) <= 200),
  v jsonb,
  updated_at timestamptz not null default clock_timestamp(),
  primary key (user_id, k)
);
create index if not exists quest_items_changed on public.quest_items (user_id, updated_at, k);

-- 바뀐 시각은 기기 시계가 아니라 서버 시계로 적는다
create or replace function public.quest_items_touch() returns trigger
language plpgsql set search_path = '' as $$
begin
  new.updated_at := clock_timestamp();
  return new;
end $$;
drop trigger if exists quest_items_touch on public.quest_items;
create trigger quest_items_touch before insert or update on public.quest_items
  for each row execute function public.quest_items_touch();

-- 로그인한 가족 계정이 자기 기록만 읽고 쓸 수 있다
alter table public.quest_items enable row level security;
revoke all on table public.quest_items from anon, authenticated;
grant select, insert, update on table public.quest_items to authenticated;

drop policy if exists quest_items_select on public.quest_items;
create policy quest_items_select on public.quest_items for select to authenticated
  using ((select auth.uid()) = user_id);
drop policy if exists quest_items_insert on public.quest_items;
create policy quest_items_insert on public.quest_items for insert to authenticated
  with check ((select auth.uid()) = user_id);
drop policy if exists quest_items_update on public.quest_items;
create policy quest_items_update on public.quest_items for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
