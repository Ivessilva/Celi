-- Celi: área de administração e contador anônimo de visitas.
-- Rode DEPOIS do setup.sql. Cole tudo no SQL Editor do Supabase e clique em Run.
-- Pode rodar de novo sem problema.

-- 1. Quem é administrador (só dá para mudar pelo painel do Supabase, nunca pelo app)
create table if not exists public.admins (
  user_id  uuid primary key references auth.users(id) on delete cascade,
  added_at timestamptz not null default now()
);
alter table public.admins enable row level security;
revoke all on public.admins from anon, authenticated;

-- 2. Visitas: um registro por aparelho por dia. Sem IP, sem e-mail, sem localização:
--    só um código aleatório criado no próprio aparelho e se a pessoa estava com a conta aberta.
create table if not exists public.visits (
  day    date not null,
  device text not null check (device ~ '^[0-9a-f-]{36}$'),
  logged boolean not null default false,
  primary key (day, device)
);
alter table public.visits enable row level security;
revoke all on public.visits from anon, authenticated;

-- Apaga visitas com mais de 400 dias sempre que alguém registra uma visita nova
create or replace function public.log_visit(p_device text, p_logged boolean default false)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare d date := (now() at time zone 'America/Sao_Paulo')::date;
begin
  if p_device is null or p_device !~ '^[0-9a-f-]{36}$' then
    return;
  end if;
  insert into public.visits(day, device, logged)
  values (d, p_device, coalesce(p_logged, false) and auth.uid() is not null)
  on conflict (day, device) do update
    set logged = public.visits.logged or excluded.logged;
  if random() < 0.01 then
    delete from public.visits where day < d - 400;
  end if;
end;
$$;
revoke all on function public.log_visit(text, boolean) from public;
grant execute on function public.log_visit(text, boolean) to anon, authenticated;

-- 3. A pessoa logada é administradora?
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;
revoke all on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;

-- 4. Números gerais (só administradores)
create or replace function public.admin_overview()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  hoje date := (now() at time zone 'America/Sao_Paulo')::date;
  r jsonb;
begin
  if not public.is_admin() then
    raise exception 'acesso negado' using errcode = '42501';
  end if;
  select jsonb_build_object(
    'hoje', hoje,
    'contas_total',   (select count(*) from auth.users),
    'contas_hoje',    (select count(*) from auth.users where (created_at at time zone 'America/Sao_Paulo')::date = hoje),
    'contas_7d',      (select count(*) from auth.users where (created_at at time zone 'America/Sao_Paulo')::date > hoje - 7),
    'ativos_hoje',    (select count(*) from public.progress where (updated_at at time zone 'America/Sao_Paulo')::date = hoje),
    'ativos_7d',      (select count(*) from public.progress where (updated_at at time zone 'America/Sao_Paulo')::date > hoje - 7),
    'visitas_hoje',   (select count(*) from public.visits where day = hoje),
    'visitas_7d',     (select count(distinct device) from public.visits where day > hoje - 7),
    'visitas_30d',    (select count(distinct device) from public.visits where day > hoje - 30),
    'serie', (
      select coalesce(jsonb_agg(jsonb_build_object(
               'd', g.d,
               'visitas', (select count(*) from public.visits v where v.day = g.d),
               'com_conta', (select count(*) from public.visits v where v.day = g.d and v.logged),
               'novas_contas', (select count(*) from auth.users u where (u.created_at at time zone 'America/Sao_Paulo')::date = g.d)
             ) order by g.d), '[]'::jsonb)
      from (select (hoje - i) as d from generate_series(0, 13) as i) g
    )
  ) into r;
  return r;
end;
$$;
revoke all on function public.admin_overview() from public, anon;
grant execute on function public.admin_overview() to authenticated;

-- 5. Lista de jogadores com conta (só administradores)
create or replace function public.admin_players()
returns table (
  email text, nome text, entrada text, criada timestamptz, ultimo_login timestamptz,
  ultimo_jogo timestamptz, xp int, licoes int, ofensiva int, concluidas int
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.is_admin() then
    raise exception 'acesso negado' using errcode = '42501';
  end if;
  return query
  select u.email::text,
         coalesce(nullif(p.data->>'name', 'Você'), u.raw_user_meta_data->>'full_name', '')::text,
         coalesce(u.raw_app_meta_data->>'provider', 'email')::text,
         u.created_at, u.last_sign_in_at, p.updated_at,
         coalesce(((p.data->>'xp')::numeric)::int, 0),
         coalesce(((p.data->>'lessons')::numeric)::int, 0),
         coalesce(((p.data->>'streak')::numeric)::int, 0),
         coalesce((select count(*)::int from jsonb_object_keys(case when jsonb_typeof(p.data->'done') = 'object' then p.data->'done' else '{}'::jsonb end)), 0)
  from auth.users u
  left join public.progress p on p.user_id = u.id
  order by greatest(u.last_sign_in_at, p.updated_at) desc nulls last
  limit 2000;
end;
$$;
revoke all on function public.admin_players() from public, anon;
grant execute on function public.admin_players() to authenticated;

-- 6. Tornar uma conta administradora.
--    Primeiro crie sua conta no Celi. Depois troque o e-mail abaixo pelo seu e rode só esta linha.
--    Faça isso logo após criar a conta, para ter certeza de que ela é sua.
-- insert into public.admins(user_id) select id from auth.users where lower(email) = lower('seu-email@exemplo.com') on conflict do nothing;
