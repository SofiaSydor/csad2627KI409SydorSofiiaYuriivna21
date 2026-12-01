---
name: github-actions
description: Застосовуй, коли потрібно створити або перевірити GitHub Actions CI для JavaScript/npm проєкту на Linux, Windows і macOS.
---

# GitHub Actions

Створи кросплатформний GitHub Actions workflow, який делегує збірку та тести локальним CI-скриптам проєкту.

## Вхід

- У корені проєкту існують `ci.sh` і `ci.bat`.

Перевір наявність обох файлів перед початком. Якщо якогось файла немає, повідом про це та зупинись.

## Вихід

Створи `.github/workflows/ci.yml` з такими властивостями:

- Тригери `push` і `pull_request` лише для гілок `develop` та `master`.
- Одна job із matrix `os: [ubuntu-latest, windows-latest, macos-latest]`.
- `strategy.fail-fast: false`.
- Кроки:
  1. Checkout репозиторію через `actions/checkout@v4`.
  2. Налаштування Node.js через `actions/setup-node@v4` з `node-version: "20"`.
  3. Для не-Windows runner — `shell: bash` і лише запуск `./ci.sh`.
  4. Для Windows runner — `shell: cmd` і лише запуск `ci.bat`.
  5. Завантаження `dist/` через `actions/upload-artifact@v4`, з унікальним ім'ям `hello-${{ matrix.os }}` і `if-no-files-found: error`.

Приклад workflow:

```yaml
name: CI

on:
  push:
    branches: [develop, master]
  pull_request:
    branches: [develop, master]

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, windows-latest, macos-latest]
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: "20"
      - name: Run CI on Unix
        if: runner.os != 'Windows'
        shell: bash
        run: ./ci.sh
      - name: Run CI on Windows
        if: runner.os == 'Windows'
        shell: cmd
        run: ci.bat
      - uses: actions/upload-artifact@v4
        with:
          name: hello-${{ matrix.os }}
          path: dist/
          if-no-files-found: error
```

У `run` кроків workflow дозволені лише команди `./ci.sh` або `ci.bat` у відповідних кроках. Не додавай прямі виклики `npm`, `node` чи `jest` у workflow. Не додавай конфіденційних значень або посилань на них.

## Порядок роботи

1. Перевір наявність вхідних CI-скриптів і цільового workflow.
2. Якщо `ci.yml` уже існує, перевір його вміст і не перезаписуй його мовчки. Збережи сумісні зміни; про конфліктний вміст повідом.
3. Створи або онови лише `.github/workflows/ci.yml`, дотримуючись вимог вище.
4. Перевір валідність YAML через `actionlint`, якщо він доступний; інакше скористайся Python із PyYAML, наприклад:

   ```sh
   python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
   ```

5. Переконайся, що в workflow є всі три runner-и та немає слів `token`, `password` або `secret` (без урахування регістру).
6. Переконайся, що жоден `run` крок не викликає `npm`, `node` чи `jest` напряму, а обидва CI-скрипти запускаються у правильних shell.
7. Покажи diff або список змін і результати перевірок.

## Перевірки

- YAML валідний: перевір через `actionlint` або `python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"`.
- У `ci.yml` є `ubuntu-latest`, `windows-latest` і `macos-latest`.
- У кроках `run` викликається лише `ci.sh` або `ci.bat`, без прямих `npm`, `node` чи `jest`.
- У файлі немає слів `token`, `password` або `secret`.

## Типова помилка

Якщо `ci.sh` не має права на виконання, виправ Git executable-біт лише для цього файла командою `git update-index --chmod=+x -- ci.sh` (за потреби додай до індексу лише `ci.sh`). Після цього перевір біт і повторно перевір workflow. Не обходь проблему запуском окремих npm-команд у workflow.

## Приклад

Вхід:

```text
ci.sh існує
ci.bat існує
```

Очікуваний результат:

```text
.github/workflows/ci.yml створено
Workflow YAML валідний
Matrix містить ubuntu-latest, windows-latest і macos-latest
Кроки run запускають лише ./ci.sh або ci.bat
```
