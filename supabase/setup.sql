-- Celi: configuração do banco no Supabase.
-- Cole tudo no SQL Editor do seu projeto e clique em Run. Pode rodar de novo sem problema.

-- 1. Progresso de cada pessoa (um registro por conta)
create table if not exists public.progress (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 2. Segurança: só quem entrou na conta acessa a tabela, e cada pessoa só lê e grava o próprio progresso
revoke all on public.progress from anon;
grant select, insert, update on public.progress to authenticated;
alter table public.progress enable row level security;

drop policy if exists "ler o próprio progresso" on public.progress;
create policy "ler o próprio progresso" on public.progress
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "criar o próprio progresso" on public.progress;
create policy "criar o próprio progresso" on public.progress
  for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "atualizar o próprio progresso" on public.progress;
create policy "atualizar o próprio progresso" on public.progress
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- Limite de tamanho do progresso (evita abuso): 200 KB
alter table public.progress drop constraint if exists progress_tamanho;
alter table public.progress add constraint progress_tamanho check (pg_column_size(data) < 200000);

-- 3. Excluir a própria conta (exigido pela App Store). Apaga a conta e, em cascata, o progresso.
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'não autenticado';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
