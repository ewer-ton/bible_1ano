-- ============================================================
-- Plano de Leitura Bíblica 2027 — Família
-- Cole este arquivo inteiro no SQL Editor do Supabase e clique
-- em "Run". Ele cria a tabela de registros e as regras de acesso.
-- ============================================================

-- Tabela: uma linha por pessoa e dia do plano (dia 1 = 01/01/2027,
-- dia 365 = 31/12/2027). A chave primária (pessoa, dia) garante que
-- marcar de novo apenas atualiza a mesma linha (upsert).
create table if not exists public.registros (
  pessoa        text        not null
                check (pessoa in ('ewerton','benjamin','lais','leticia','jacqueline')),
  dia           int         not null check (dia between 1 and 365),
  feito         boolean     not null default false,
  texto         text        not null default '',
  feito_em      timestamptz,
  atualizado_em timestamptz not null default now(),
  primary key (pessoa, dia)
);

-- Mantém atualizado_em sempre com o horário da última gravação.
create or replace function public.registros_atualizado_em()
returns trigger
language plpgsql
as $$
begin
  new.atualizado_em = now();
  return new;
end;
$$;

drop trigger if exists registros_atualizado_em on public.registros;
create trigger registros_atualizado_em
  before insert or update on public.registros
  for each row execute function public.registros_atualizado_em();

-- Segurança em nível de linha (RLS): sem policies, ninguém acessa.
-- A página usa a chave "anon" (pública por design), então liberamos
-- para anon apenas ler, inserir e atualizar registros desta tabela.
-- Apagar NÃO é liberado: desmarcar uma leitura grava feito = false.
alter table public.registros enable row level security;

drop policy if exists "familia pode ler"      on public.registros;
drop policy if exists "familia pode inserir"  on public.registros;
drop policy if exists "familia pode atualizar" on public.registros;

create policy "familia pode ler"
  on public.registros for select
  to anon
  using (true);

create policy "familia pode inserir"
  on public.registros for insert
  to anon
  with check (true);

create policy "familia pode atualizar"
  on public.registros for update
  to anon
  using (true)
  with check (true);

-- Observação honesta sobre segurança: com essas policies, qualquer
-- pessoa que conheça a URL do projeto e a chave anon (visível no
-- código da página) consegue ler e alterar os registros. O código
-- da família na página é uma barreira simples contra curiosos, não
-- segurança forte. Para um plano de leitura em família, esse nível
-- costuma ser suficiente; não guarde nada sensível nos textos.

-- ============================================================
-- Gamificação: quando a leitura foi marcada como feita.
-- A página usa feito_em para calcular o atraso (no dia = 100 pts,
-- atrasada perde 10 pts por dia, mínimo 10). Registros sem
-- feito_em (antigos) são tratados como no prazo, sem punir.
-- Se você já tinha criado a tabela antes desta coluna existir,
-- rode só o ALTER TABLE abaixo (ele é seguro de repetir):
-- ============================================================
alter table public.registros
  add column if not exists feito_em timestamptz;
