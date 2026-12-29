# manim-animations

Animações feitas com [Manim Community](https://www.manim.community/).

## Estrutura

| Pasta | O que vai nela |
| --- | --- |
| `projetos/` | Uma pasta por animação |
| `comum/` | Código e estilos usados por mais de um projeto |
| `comandos/` | Scripts e guia de renderização |
| `fontes/` | Fontes tipográficas (`.ttf`, `.otf`) |

## Instalação

O Manim precisa das bibliotecas Cairo e Pango no sistema. Veja o
[guia de instalação](https://docs.manim.community/en/stable/installation.html).

```bash
pip install -r requirements.txt
```

## Novo projeto

```bash
cp -r projetos/_modelo projetos/nome-do-projeto
```

```bash
./comandos/renderizar.sh nome-do-projeto
```

## Projetos

| Projeto | Descrição |
| --- | --- |
| [`_modelo`](projetos/_modelo) | Ponto de partida para novos projetos |

## Antes de subir arquivos

O repositório é público. Não inclua senhas, chaves, material de clientes nem
fontes cuja licença não permita redistribuição.
