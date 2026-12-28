# ⚠️ ARA 5588 · Guía · Contaminación Hídrica

[![CI](https://github.com/allyxzs/ara5588/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5588/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5588/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5588/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5588/)

## Acerca de
Agente local-first y trilingüe para **Contaminación Hídrica** en el rol de **Guía**. Registra momentos y arma la retrospectiva.

- ⚠️ Primeros pasos en contaminación hídrica
- ⚠️ Rutina de contaminación hídrica
- ⚠️ Errores comunes en contaminación hídrica
- ⚠️ Revisión de contaminación hídrica

## Captura
![ARA 5588 screenshot](docs/screenshot.png)

## Demostración
![ARA 5588 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5588.cr` with specs in `spec/ara5588_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
