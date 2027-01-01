// Configuração da sincronização com o Supabase.
// Projeto: plano-leitura-2027 (São Paulo)
// A chave publishable é pública por design e pode ficar visível na página.
// Quem protege os dados são as policies (RLS) do supabase-schema.sql.
// NUNCA coloque aqui a chave service_role/secret.

window.PLANO_CONFIG = {
  SUPABASE_URL: "https://nlqgfulsrkpqflefuidi.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_3LIrt4uB8Af6L4AmZ8LleA_1Qv2DO2g",
  FAMILIA_CODIGO: "leitura2027" // troque por um código só da família
};
