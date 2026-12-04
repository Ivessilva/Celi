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
- **Praticar:** revisão inteligente com os exercícios que você errou, corrida relâmpago de 60 segundos e prática livre.
- **Mapa de carreira em 3D:** sete ilhas, uma por nível, com exemplos de cargos para cada uma.

O progresso fica salvo no navegador (`localStorage`). Nenhum dado é enviado para servidores.

## Arquivos

- `index.html`: o jogo inteiro (HTML, CSS e JavaScript)
- `celi.webp`: o mascote Celi
- `privacidade.html` e `termos.html`: política de privacidade e termos de uso, com endereço público para preencher nas lojas de apps
- `.nojekyll`: faz o GitHub Pages publicar os arquivos como estão

## Publicar com GitHub Pages

Em **Settings › Pages**, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)`. Em alguns minutos o jogo fica disponível em `https://<seu-usuário>.github.io/<repositório>/`.

## Dependências externas

- [Three.js r128](https://threejs.org/), carregado do cdnjs, só para o mapa de carreira em 3D
- Fontes Fredoka, Nunito e JetBrains Mono, do Google Fonts

Sem internet, o jogo continua funcionando, mas o mapa 3D não carrega e as fontes mudam para as do sistema.

## Aviso legal

O Celi é um projeto independente, sem vínculo com a Microsoft, o Google ou outros fabricantes de planilhas. Microsoft Excel, Power Query, Power Pivot e VBA são marcas da Microsoft Corporation, citadas só para indicar o conteúdo ensinado.
