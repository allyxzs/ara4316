# 🎥 ARA 4316 · Organizador · Documentários

[![CI](https://github.com/allyxzs/ara4316/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4316/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4316/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4316/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4316/)

## Sobre
Agent local-first e trilíngue para **Documentários** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🎥 Notas de campo
- 🎥 Lista de entrevistas
- 🎥 Imagens de arquivo
- 🎥 Checagem de fatos

## Print
![ARA 4316 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4316 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4316.cr` with specs in `spec/ara4316_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
