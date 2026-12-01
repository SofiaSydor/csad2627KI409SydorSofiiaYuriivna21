---
description: Створити та перевірити GitHub Actions workflow для кросплатформного CI проєкту.
agent: build-engineer
---

# Create Actions

## Передумови

- `ci.sh` існує в корені репозиторію.
- `ci.bat` існує в корені репозиторію.

Перевір наявність обох файлів перед початком. Якщо якогось файла немає, повідом про це та зупинись.

## Дії

1. Прочитай і виконай інструкції зі skill `.github/skills/github-actions/SKILL.md`.
2. Дотримуйся описаних у skill вимог до тригерів, matrix, кроків і завантаження artifacts.
3. Перевір наявний `.github/workflows/ci.yml` перед змінами; не перезаписуй конфліктний вміст без перевірки.

## Очікувані файли

- `.github/workflows/ci.yml`

## Команди перевірки

- Перевір валідність YAML через `actionlint .github/workflows/ci.yml`; якщо `actionlint` недоступний, виконай:

  ```sh
  python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
  ```

- Перевір наявність усіх трьох ОС:

  ```sh
  python -c "from pathlib import Path; text=Path('.github/workflows/ci.yml').read_text(encoding='utf-8'); required=('ubuntu-latest', 'windows-latest', 'macos-latest'); assert all(os in text for os in required)"
  ```

  Переконайся, що результат містить `ubuntu-latest`, `windows-latest` і `macos-latest`.

- Переглянь усі `run` кроки:

  ```sh
  python -c "from pathlib import Path; text=Path('.github/workflows/ci.yml').read_text(encoding='utf-8'); runs=[line.split('run:', 1)[1].strip() for line in text.splitlines() if 'run:' in line]; assert runs and all(command in ('./ci.sh', 'ci.bat') for command in runs)"
  ```

  Переконайся, що вони запускають лише `./ci.sh` або `ci.bat`, без прямих команд `npm`, `node` чи `jest`.

## Повідомлення про помилку

- Якщо `ci.sh` або `ci.bat` відсутній, повідом його шлях і зупинись.
- Якщо skill відсутній, YAML невалідний або одна з перевірок не пройшла, повідом причину та не оголошуй роботу успішною.
- Якщо `ci.sh` не має права на виконання, дотримуйся інструкцій skill щодо виправлення executable-біта; не замінюй його прямими npm-командами у workflow.

## Ідемпотентність

Перед змінами перевір, чи існує `.github/workflows/ci.yml`. Зберігай сумісний наявний вміст і не перезаписуй конфліктний файл без перевірки. Повторний запуск не повинен дублювати тригери, jobs або кроки.
