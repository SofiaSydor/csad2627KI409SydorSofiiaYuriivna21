# Архітектура AI-агента

## 1. Які проблеми вирішує агент

Агент автоматизує створення відтворюваного JavaScript-проєкту Hello World у наявному репозиторії: початкову структуру, npm scripts, збірку, Jest-тести та кросплатформний CI. Інструкції задають порядок роботи, перевірки результатів і правила безпечної роботи з файлами, зокрема захист від перезапису несумісного вмісту та дублювання при повторному запуску.

## 2. Skills та їхні обов'язки

- **`project-scaffold`** — створює базовий scaffold JavaScript-проєкту `hello`: `src/hello.js`, `src/add.js`, порожні каталоги `tests/` і `docs/`, а також `README.md`, якщо його ще немає.
- **`build-and-test`** — налаштовує `package.json`, Jest-тест `BasicAddition`, генерацію `package-lock.json`, копіювання вихідних файлів у `dist/` та локальні CI-скрипти для Bash і Windows.
- **`github-actions`** — описує GitHub Actions workflow для Linux, Windows і macOS, який запускає відповідний локальний CI-скрипт і завантажує `dist/` як artifact.

## 3. Commands для користувача

- `/git-init` — перевіряє Git-репозиторій і створює або доповнює `.gitignore`.
- `/create-project` — створює scaffold JavaScript-проєкту.
- `/create-build` — налаштовує npm scripts, збірку, Jest і локальні CI-скрипти.
- `/create-actions` — створює GitHub Actions workflow.
- `/check` — перевіряє файли, skills, збірку, тести, CI та правила Git ignore у режимі лише читання; виводить статус `PASSED` або `FAILED`.
- `/init` — послідовно виконує всі етапи та завершується успішно лише після `PASSED` від `/check`.

## 4. Дані між етапами

1. `/create-project` отримує `project_name=hello` і `language=JavaScript`.
2. Skill `project-scaffold` створює `src/hello.js`, який виводить `Hello, World!` і використовує `add`, та `src/add.js`, який експортує `add(a, b)` через CommonJS.
3. Skill `build-and-test` налаштовує `package.json` з назвою `hello`, npm scripts і Jest. `scripts/build.js` копіює `src/hello.js` та `src/add.js` у `dist/`. `tests/basic.test.js` перевіряє додавання. `ci.sh` і `ci.bat` встановлюють залежності, запускають тести та збірку.
4. Skill `github-actions` створює `.github/workflows/ci.yml`. Workflow використовує matrix `ubuntu-latest`, `windows-latest` і `macos-latest`, делегує виконання відповідному `ci.sh` або `ci.bat` і завантажує `dist/`.
5. `/check` перевіряє результат, не змінюючи файли проєкту; побічні результати перевірок дозволені лише в `node_modules/` і `dist/`.

Узагальнений потік: `project_name` → `src/` → `package.json` і `scripts/build.js` → `ci.sh` / `ci.bat` → `.github/workflows/ci.yml`.

## 5. Обробка помилок оркестратором `init`

`/init` читає та виконує prompt-файли в суворому порядку: `git-init`, `create-project`, `create-build`, `create-actions`, `check`. Після кожного кроку він перевіряє результат і не запускає наступний крок, якщо поточний завершився помилкою. У разі збою оркестратор зупиняється, повідомляє крок, причину та необхідне виправлення, позначає наступні кроки як `NOT RUN` і не оголошує успіх. Загальний статус `PASSED` дозволений лише тоді, коли всі кроки пройшли, а `check` явно повернув `PASSED`.

## 6. Відповідність файлів ролям

| Роль | Розташування | Призначення |
|---|---|---|
| Agent | `.github/agents/build-engineer.agent.md` | Роль build engineer, правила та доступні можливості агента |
| Skills | `.github/skills/project-scaffold/SKILL.md` | Scaffold проєкту |
| Skills | `.github/skills/build-and-test/SKILL.md` | Збірка, залежності, тести та локальні CI-скрипти |
| Skills | `.github/skills/github-actions/SKILL.md` | GitHub Actions CI |
| Commands | `.github/prompts/git-init.prompt.md` | Перевірка репозиторію та `.gitignore` |
| Commands | `.github/prompts/create-project.prompt.md` | Створення scaffold |
| Commands | `.github/prompts/create-build.prompt.md` | Налаштування збірки та тестування |
| Commands | `.github/prompts/create-actions.prompt.md` | Створення workflow |
| Commands | `.github/prompts/check.prompt.md` | Перевірка результату в режимі лише читання |
| Commands | `.github/prompts/init.prompt.md` | Оркестрація повного циклу |

## 7. Формат VS Code Copilot

Інструкції використовують формат VS Code Copilot: custom agent у `.github/agents/`, prompt files у `.github/prompts/` і agent skills у `.github/skills/`.
