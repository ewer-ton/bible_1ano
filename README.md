# Plano de Leitura Bíblica 2027 — Família

Página do plano de leitura bíblica anual de 2027 para Ewerton, Benjamin,
Laís, Letícia e Jacqueline: dashboard da família, uma aba por pessoa com
marcação diária e texto sobre a leitura do dia, estatísticas com filtro
por pessoa ou família e comparativos por mês e por Semana (a semana
começa no domingo).

Com a sincronização configurada, cada pessoa marca a leitura de qualquer
aparelho e todo mundo vê o progresso da família atualizado. Sem
configuração, a página funciona em **modo local** (marcações só no
navegador daquele aparelho).

## Passo a passo

### 1. Criar o banco gratuito no Supabase (uma vez só)

1. Crie uma conta gratuita em <https://supabase.com> e clique em
   **New project**. Dê um nome (ex.: `plano-leitura-2027`), defina uma
   senha do banco (guarde, não é usada na página) e crie o projeto.
   O plano gratuito é mais que suficiente para a família.
2. No menu do projeto, abra **SQL Editor → New query**, cole todo o
   conteúdo do arquivo [`supabase-schema.sql`](supabase-schema.sql) e
   clique em **Run**. Isso cria a tabela `registros` e as regras de
   acesso (RLS).
3. Abra **Settings → API** e copie dois valores:
   - **Project URL** (algo como `https://abcdefgh.supabase.co`)
   - a chave **anon public** (uma sequência longa começando com `eyJ...`)

### 2. Preencher o `config.js`

Abra o arquivo [`config.js`](config.js) e preencha:

```js
window.PLANO_CONFIG = {
  SUPABASE_URL: "https://abcdefgh.supabase.co",   // sua Project URL
  SUPABASE_ANON_KEY: "eyJ...",                    // sua chave anon public
  FAMILIA_CODIGO: "um-codigo-so-da-familia"       // troque e compartilhe
};
```

> A chave **anon** é pública por design e pode ficar visível na página;
> quem protege os dados são as policies criadas pelo SQL. **Nunca**
> coloque no `config.js` a chave `service_role`.
>
> O código da família é uma barreira simples contra curiosos, não
> segurança forte: quem tiver o link da página e souber o código entra.
> Não guarde nada sensível nos textos das leituras.

### 3. Publicar no GitHub Pages

1. Crie um repositório novo no GitHub (público, para o Pages gratuito),
   ex.: `plano-leitura-biblica-2027`.
2. Envie estes arquivos para a raiz do repositório: `index.html`,
   `config.js`, `supabase-schema.sql`, `README.md` e `.nojekyll`.
3. No repositório, abra **Settings → Pages**.
4. Em **Build and deployment**, escolha **Deploy from a branch**,
   branch `main`, pasta `/ (root)`, e salve.
5. Aguarde alguns minutos: o endereço fica
   `https://SEU-USUARIO.github.io/plano-leitura-biblica-2027/`.

### 4. Como cada pessoa da família usa

1. Abrir o link da página no celular ou computador.
2. Na primeira vez, digitar o **código da família** (fica guardado
   naquele aparelho; só pede de novo se limpar o navegador).
3. Tocar no **seu nome** na aba correspondente.
4. Marcar **lido** no dia e escrever o texto sobre a leitura. Salva
   sozinho: o indicador no topo mostra `salvando…`, `☁️ salvo` ou erro.
   Sem internet, as marcações ficam numa fila no aparelho e são
   enviadas quando a conexão voltar — nada se perde.
5. O **Dashboard** mostra como está a família toda; o botão
   **↻ Atualizar** busca as marcações mais recentes dos outros.

## Backup em JSON

Mesmo com sincronização, a página mantém **Exportar/Importar JSON** no
Dashboard (e exportação individual na aba de cada pessoa) como backup.
Ao importar com a sincronização ativa, os dados importados também são
enviados para a nuvem.

## 🎮 Gamificação: pontos, ranking e conquistas

Ao abrir a página, o Dashboard mostra o painel **⚡ Hoje** (quem já leu
hoje ✅, quem ainda não ⏳ e quantos pontos cada um fez hoje) e o
**🏆 Ranking da família** (1º a 5º, com pontos, dias lidos, sequência,
seta de variação desde ontem e conquistas). Cada aparelho pode dizer
"quem é você" para destacar a sua posição. O ranking também aparece na
aba **Estatísticas**, junto com o gráfico de pontos acumulados no ano.

### Regras de pontuação

- 📖 Leitura marcada **no próprio dia**: **100 pontos** (adiantada
  também vale 100).
- ⏰ Leitura **atrasada**: perde **10 pontos por dia** de atraso
  (1 dia depois = 90, 2 dias = 80, …), com **mínimo de 10 pontos** —
  o esforço de recuperar nunca zera.
- 🔥 **Sequência**: a partir de 3 dias seguidos, bônus de +5 por dia
  seguido (3º dia +5, 4º +10, 5º +15, 6º +20, 7º em diante +25, teto).
- ✍️ **Texto do dia** escrito: **+10 pontos**.
- Registros antigos, sem data de marcação, são tratados como no prazo
  (ninguém é punido retroativamente).

Para calcular o atraso, a página grava **quando** a leitura foi marcada
como feita: coluna `feito_em` na tabela `registros` (e no estado local /
JSON). **Se a tabela já existia** antes da gamificação, rode no SQL
Editor do Supabase apenas:

```sql
alter table public.registros
  add column if not exists feito_em timestamptz;
```

(O `supabase-schema.sql` atualizado já inclui a coluna para instalações
novas e esse `ALTER TABLE` no final, seguro de repetir.)

### Conquistas 🏅

🌱 Primeira leitura · 🔥 7 dias seguidos · 🏅 30 dias seguidos ·
⭐ Semana perfeita · 👑 Mês perfeito · 💪 Recuperou o atraso (ficou em
dia depois de ter atrasado) · ✍️ 10 textos escritos. As conquistas de
cada pessoa aparecem no ranking e no cartão dela no Dashboard.
