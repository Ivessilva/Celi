# Celi

Jogo para aprender planilhas eletrônicas do básico ao avançado, com o mascote que dá nome ao app, em lições curtas no estilo trilha de níveis.

Abra o `index.html` no navegador e jogue. Não precisa instalar nada nem montar um build.

## Os 7 níveis

| Nível | Tema | Desafio de fase |
|---|---|---|
| 1 · O Aprendiz | Controle de Terreno | Arrumar uma tabela de 500 linhas e deixá-la pronta para imprimir |
| 2 · O Calculista | Matemática Básica | Orçamento mensal com total, média por dia e maior despesa |
| 3 · O Estrategista | Lógica e Travas | Painel de comissões com "Meta Batida" e bônus automático |
| 4 · O Rastreador | Cruzamento de Dados | Ficha de consulta com lista suspensa, PROCX e alerta de estoque |
| 5 · O Analista | Resumo e Visual | Tabela dinâmica de 4.800 linhas em dois minutos |
| 6 · O Arquiteto | Dashboards e Fórmulas Dinâmicas | Painel gerencial filtrado por período |
| 7 · O Mestre da Automação | Endgame | Fluxo com Power Query, DAX, VBA e Atualizar Tudo |

## O que tem no jogo

- **Miniplanilha que calcula de verdade.** Suporta as funções em português, separador `;`, referências com `$`, outras abas (`Estoque!A2`) e funções que preenchem várias células (FILTRO, ÚNICO, CLASSIFICAR).
- **Vários tipos de exercício:** múltipla escolha, atalhos de teclado reais, cliques na planilha, montar fórmulas com blocos, formatação condicional e tabela dinâmica.
- **Elementos de jogo:** corações, ofensiva, gemas, meta diária, combos, missões, loja e ligas de treino com rivais simulados.
- **Conta opcional:** entrar com e-mail e senha, link pelo e-mail ou Google salva o progresso na nuvem (Supabase) e sincroniza entre aparelhos. Veja como ativar em [SUPABASE.md](SUPABASE.md).
- **Praticar:** revisão inteligente com os exercícios que você errou, corrida relâmpago de 60 segundos e prática livre.
- **Mapa de carreira em 3D:** sete ilhas, uma por nível, com exemplos de cargos para cada uma.

Sem conta, o progresso fica salvo só no navegador (`localStorage`). Com conta, ele também é guardado no Supabase.

## Arquivos

- `index.html`: o jogo inteiro (HTML, CSS e JavaScript)
- `celi.webp`: o mascote Celi
- `manifest.webmanifest`, `sw.js` e `icons/`: fazem do jogo um app instalável que funciona sem internet
- `vendor/`: fontes e Three.js incluídos no projeto, sem depender de servidores externos
- `config.js`, `vendor/supabase.js` e `supabase/setup.sql`: contas e progresso na nuvem
- `package.json`, `capacitor.config.json` e `scripts/`: geram os apps de Android e iPhone com o Capacitor
- `privacidade.html` e `termos.html`: política de privacidade e termos de uso, com endereço público para preencher nas lojas de apps
- `.nojekyll`: faz o GitHub Pages publicar os arquivos como estão

## Publicar com GitHub Pages

Em **Settings › Pages**, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)`. Em alguns minutos o jogo fica disponível em `https://<seu-usuário>.github.io/<repositório>/`.

## Funciona sem internet

Depois da primeira visita, o service worker (`sw.js`) guarda todos os arquivos e o jogo abre mesmo offline. Ao mudar qualquer arquivo, aumente o número de `VERSAO` em `sw.js` para os aparelhos baixarem a versão nova.

Fontes (Fredoka, Nunito e JetBrains Mono, licença SIL OFL 1.1) e [Three.js r128](https://threejs.org/) (licença MIT) estão na pasta `vendor/`.

## Gerar os apps para as lojas

Requisitos: Node.js 24 ou mais recente (exigido pelo Capacitor 9); Android Studio para o Android; um Mac com Xcode para o iPhone.

```bash
npm install
npm run android   # gera www/, sincroniza e abre o projeto no Android Studio
npm run ios       # o mesmo para o Xcode (só no Mac)
```

O identificador do app é `io.github.ivessilva.celi`. Dentro dos apps, o Celi usa dois plugins nativos:

- **Notificações locais:** o lembrete diário chega no horário escolhido mesmo com o app fechado.
- **Vibração:** toque leve no acerto e duplo no erro.

Na versão web, a vibração funciona no Android, e o lembrete aparece quando o app está aberto.

## Aviso legal

O Celi é um projeto independente, sem vínculo com a Microsoft, o Google ou outros fabricantes de planilhas. Microsoft Excel, Power Query, Power Pivot e VBA são marcas da Microsoft Corporation, citadas só para indicar o conteúdo ensinado.
