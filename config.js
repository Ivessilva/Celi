/* Configuração das contas do Celi (Supabase).
   Cole aqui os dois valores de Project Settings › API do seu projeto no Supabase.
   A chave "anon" (publishable) é pública por natureza: a segurança vem das regras
   RLS criadas pelo arquivo supabase/setup.sql. Nunca coloque aqui a chave service_role.
   Enquanto os campos estiverem vazios, o Celi funciona normalmente, só sem contas. */
window.CELI_CONFIG = {
  supabaseUrl: 'https://ltqaligytsrkcktfgerm.supabase.co',
  // Endereço oficial do app: fora dele, a tela de conta mostra um link para cá.
  siteUrl: 'https://ivessilva.github.io/Celi/',
  supabaseAnonKey: 'sb_publishable_KwPJoVaHcX5Vsb-gBhPxvw_DqVS7mMk',
  // Formas de entrar com outras contas. Deixe só as que estão ativadas no Supabase.
  // 'apple' exige configurar o Sign in with Apple (conta Apple Developer).
  providers: []
};
