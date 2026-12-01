---
name: build-and-test
description: Застосовуй, коли потрібно налаштувати npm scripts, збірку, Jest-тести та кросплатформні CI-скрипти для наявного JavaScript-проєкту.
---

# Build and Test

Налаштуй збірку, юніт-тестування та локальні CI-скрипти для наявного JavaScript-проєкту.

## Вхід

- `src/hello.js` уже існує.
- `src/add.js` уже існує.

Перевір наявність обох файлів перед початком. Якщо якогось файла немає, повідом про це та зупинись.

## Вихід

- `package.json`:
  - `name`: `hello`
  - `version`: `1.0.0`
  - `private`: `true`
  - `scripts.start`: `node src/hello.js`
  - `scripts.build`: `node scripts/build.js`
  - `scripts.test`: `jest`
  - `devDependencies.jest`: Jest як залежність для розробки
- `scripts/build.js` — кросплатформно створює `dist/` і копіює до нього `src/hello.js` та `src/add.js`.
- `tests/basic.test.js` — Jest-тест `BasicAddition`, який перевіряє `expect(add(2, 3)).toBe(5)`.
- `package-lock.json` — згенерований командою `npm install`.
- `ci.sh` — Bash CI-скрипт із `set -euo pipefail`.
- `ci.bat` — Windows CI-скрипт.

## Порядок роботи

1. Перевір наявність `node` і `npm`, а також двох вхідних файлів.
2. Перевір цільові файли перед записом. Не перезаписуй наявний файл із відмінним вмістом: повідом його шлях і конфлікт. Якщо файл уже відповідає вимогам, залиш його без змін.
3. Створи або онови `package.json` ідемпотентно: змінюй потрібні властивості, не додавай дублікати ключів і зберігай непов'язані поля. Додай Jest командою `npm install --save-dev jest`, щоб отримати дійсну версію залежності.
4. Створи `scripts/build.js`, використовуючи вбудовані модулі `fs` і `path`. Визначай шляхи відносно `__dirname`, створи `dist/` через `fs.mkdirSync(..., { recursive: true })` і скопіюй обидва вхідні файли через `fs.copyFileSync`.
5. Створи `tests/basic.test.js`, який імпортує `add` з `../src/add` і містить тест із назвою `BasicAddition`, що перевіряє `expect(add(2, 3)).toBe(5)`.
6. Після налаштування залежностей виконай `npm install`, щоб згенерувати узгоджений `package-lock.json`. Не створюй lock-файл вручну. Якщо `package-lock.json` уже існує, перевір його сумісність і не перезаписуй несумісний файл мовчки.
7. Створи `ci.sh`:

   ```bash
   #!/usr/bin/env bash
   set -euo pipefail

   if [ -f package-lock.json ]; then
     npm ci
   else
     npm install
   fi

   npm test
   npm run build
   ```

   Зроби файл виконуваним у Git: додай лише `ci.sh` до індексу, якщо він ще не відстежується, а потім виконай `git update-index --chmod=+x -- ci.sh`.
8. Створи `ci.bat`. Кожен виклик `npm` має використовувати `call`, а наступний рядок має перевіряти `%errorlevel%` і завершувати скрипт із ненульовим кодом при помилці. Встановлюй залежності за наявністю lock-файла:

   ```bat
   @echo off
   if not exist package-lock.json goto install_deps
   call npm ci
   if %errorlevel% neq 0 exit /b %errorlevel%
   goto deps_done

   :install_deps
   call npm install
   if %errorlevel% neq 0 exit /b %errorlevel%

   :deps_done
   call npm test
   if %errorlevel% neq 0 exit /b %errorlevel%
   call npm run build
   if %errorlevel% neq 0 exit /b %errorlevel%
   ```

9. Запусти Jest-тести, `npm run build`, а потім `node dist/hello.js`. Повідом diff або список змін і результати перевірок.

## Перевірки

- Jest успішно запускається і показує `BasicAddition` як пройдений тест.
- Існує `dist/hello.js`.
- `node dist/hello.js` друкує `Hello, World!`.
- `ci.sh` має executable-біт у Git.
- У `ci.bat` кожна команда `npm` має префікс `call` та перевірку коду завершення.

## Типові помилки

- Якщо `node` або `npm` не знайдено, зупинись і повідом, що саме відсутнє; не імітуй успішну перевірку.
- Якщо `package-lock.json` відсутній, `npm ci` запускати не можна. Спочатку виконай `npm install`, щоб створити lock-файл; у CI-скриптах використовуй `npm install` лише як fallback за відсутності lock-файла.
- У `ci.bat` без `call` виконання batch-файла може перерватися після першої npm-команди. Переконайся, що `call` і перевірка `%errorlevel%` стоять після кожної npm-команди.

## Приклад

Вхід:

```text
src/hello.js існує
src/add.js існує
```

Очікуваний результат після перевірок:

```text
PASS tests/basic.test.js
  ✓ BasicAddition

node dist/hello.js
Hello, World!
```
