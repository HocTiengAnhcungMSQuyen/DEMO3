-- Chạy toàn bộ file này trong Supabase -> SQL Editor

create table if not exists public.class_nicknames (
    grade integer primary key check (grade between 1 and 12),
    nickname text not null check (char_length(trim(nickname)) between 1 and 60),
    updated_at timestamptz not null default now()
);

alter table public.class_nicknames enable row level security;

drop policy if exists "class_nicknames_select_public" on public.class_nicknames;
create policy "class_nicknames_select_public"
on public.class_nicknames for select to anon, authenticated
using (true);

-- DEMO: cho phép frontend hiện tại lưu bằng anon key.
-- Production nên đổi sang Supabase Auth + RLS chặt hơn.
drop policy if exists "class_nicknames_insert_public" on public.class_nicknames;
create policy "class_nicknames_insert_public"
on public.class_nicknames for insert to anon, authenticated
with check (
    grade between 1 and 12
    and char_length(trim(nickname)) between 1 and 60
);

drop policy if exists "class_nicknames_update_public" on public.class_nicknames;
create policy "class_nicknames_update_public"
on public.class_nicknames for update to anon, authenticated
using (true)
with check (
    grade between 1 and 12
    and char_length(trim(nickname)) between 1 and 60
);

-- Realtime để học viên có thể nhận thay đổi khi Admin lưu.
alter publication supabase_realtime add table public.class_nicknames;

-- Dữ liệu mẫu (không bắt buộc):
-- insert into public.class_nicknames (grade, nickname)
-- values (6, 'ENG FLYER'), (9, 'ENG TEEN'), (11, 'ENG HS')
-- on conflict (grade) do update
-- set nickname = excluded.nickname, updated_at = now();
