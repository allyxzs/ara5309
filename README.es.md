# 🌬️ ARA 5309 · Curador · Respiración Consciente

[![CI](https://github.com/allyxzs/ara5309/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5309/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5309/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5309/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5309/)

## Acerca de
Agente local-first y trilingüe para **Respiración Consciente** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🌬️ Primeros pasos en respiración consciente
- 🌬️ Rutina de respiración consciente
- 🌬️ Errores comunes en respiración consciente
- 🌬️ Revisión de respiración consciente

## Captura
![ARA 5309 screenshot](docs/screenshot.png)

## Demostración
![ARA 5309 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Contenido educativo de bienestar: no diagnostica y no sustituye terapia ni atención profesional. En crisis, busca ayuda profesional o de emergencia.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5309.cr` with specs in `spec/ara5309_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
