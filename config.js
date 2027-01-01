// Configuração da sincronização com o Supabase.
//
// Enquanto SUPABASE_URL e SUPABASE_ANON_KEY estiverem vazios, a página
// funciona em MODO LOCAL: as marcações ficam só no navegador de cada
// aparelho, sem sincronizar entre a família.
//
// Para ativar a sincronização (passo a passo completo no README.md):
//   1. Crie um projeto gratuito em https://supabase.com
//   2. Rode o arquivo supabase-schema.sql no SQL Editor do projeto
//   3. Em Settings > API, copie a "Project URL" e a chave "anon public"
//   4. Cole os dois valores abaixo, entre as aspas
//   5. Troque o FAMILIA_CODIGO por um código só da família e compartilhe
//      com Benjamin, Laís, Letícia e Jacqueline
//
// A chave anon é pública por design: ela pode ficar visível na página.
// Quem protege os dados são as policies de segurança (RLS) criadas pelo
// supabase-schema.sql. NUNCA coloque aqui a chave "service_role".
window.PLANO_CONFIG = {
  SUPABASE_URL: "",        // ex.: "https://abcdefgh.supabase.co"
  SUPABASE_ANON_KEY: "",   // chave "anon public" de Settings > API
  FAMILIA_CODIGO: "leitura2027"  // troque por um código da família
};
