# Ativar as contas do Celi (Supabase)

O login do Celi é opcional. Enquanto o Supabase não estiver configurado, o jogo funciona normalmente e o progresso fica só no aparelho. A configuração leva uns 15 minutos.

## 1. Criar o projeto

1. Crie uma conta grátis em [supabase.com](https://supabase.com) e clique em **New project**.
2. Dê um nome (por exemplo, `celi`), crie uma senha forte para o banco e escolha a região **South America (São Paulo)**.
3. Espere o projeto ficar pronto.

## 2. Criar a tabela e as regras de segurança

1. No menu do projeto, abra **SQL Editor** e clique em **New query**.
2. Cole todo o conteúdo do arquivo [`supabase/setup.sql`](supabase/setup.sql) e clique em **Run**.

O script cria a tabela `progress`, as regras que deixam cada pessoa ver só o próprio progresso e a função que exclui a conta.

## 3. Endereços de retorno

Em **Authentication › URL Configuration**:

- **Site URL:** `https://ivessilva.github.io/Celi/`
- **Redirect URLs:** adicione `https://ivessilva.github.io/Celi/` e `https://ivessilva.github.io/Celi/**`

Sem isso, os links de confirmação, de acesso sem senha e de nova senha não voltam para o Celi.

## 4. Formas de entrar

Em **Authentication › Providers** (em algumas versões do painel: **Sign In / Providers**):

- **Email:** deixe ativado. A opção **Confirm email** pede que a pessoa confirme o e-mail antes do primeiro acesso; recomendamos manter.
- **Google:** ative e preencha o *Client ID* e o *Client Secret*. Para obter esses dois valores:
  1. No [Google Cloud Console](https://console.cloud.google.com), crie um projeto e configure a **Tela de consentimento OAuth** (tipo Externo, nome "Celi", seu e-mail de suporte e o link da política de privacidade `https://ivessilva.github.io/Celi/privacidade.html`).
  2. Em **Credenciais › Criar credenciais › ID do cliente OAuth**, escolha **Aplicativo da Web**.
  3. Em **URIs de redirecionamento autorizados**, cole o *Callback URL* que o Supabase mostra na tela do provedor Google (termina em `/auth/v1/callback`).
  4. Copie o *Client ID* e o *Client Secret* para o Supabase.

## 5. Ligar o Celi ao projeto

1. Em **Project Settings › API** (ou **API Keys**), copie a **Project URL** e a chave **anon / publishable**.
2. Cole os dois valores em [`config.js`](config.js):

```js
window.CELI_CONFIG = {
  supabaseUrl: 'https://SEU-PROJETO.supabase.co',
  supabaseAnonKey: 'SUA-CHAVE-ANON',
  providers: ['google']
};
```

Em `providers`, deixe só as formas de entrar que você ativou no passo 4: `['google']`, `['google', 'apple']` ou `[]`.

A chave anon pode ficar pública: a proteção vem das regras criadas no passo 2. **Nunca** coloque a chave `service_role` no `config.js`.

Depois de salvar, aumente o número de `VERSAO` em `sw.js` para os aparelhos baixarem a configuração nova.

## E-mails

O Supabase envia os e-mails de confirmação, de acesso e de nova senha. O serviço de e-mail gratuito é limitado a poucos envios por hora e serve para testes. Antes de lançar, configure um serviço próprio em **Authentication › Emails › SMTP Settings** (Resend, Brevo e Amazon SES têm planos gratuitos) e troque os modelos de e-mail pelos que estão em português na pasta [`supabase/emails`](supabase/emails/LEIA-ME.md) (assunto e texto de cada um).

## Nos apps das lojas

- **Login com Google no iPhone:** o item 4.8 das regras da App Store pede que um app com login de terceiros, como o Google, ofereça também uma opção equivalente que preserve a privacidade, como o login com a Apple. Antes de enviar para a App Store, ative o provedor **Apple** no Supabase (é preciso a conta Apple Developer) e acrescente `'apple'` em `providers` no `config.js`: o botão "Continuar com Apple" aparece sozinho.
- **Links que voltam para o app:** os links de e-mail e o login com Google voltam para o site. Para voltarem direto para o app instalado, configure os App Links (Android) e os Universal Links (iOS) no Capacitor. O arquivo `.well-known/assetlinks.json` do repositório `Ivessilva.github.io` já está preparado para isso.
