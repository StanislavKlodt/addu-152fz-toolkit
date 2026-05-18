# Установка Addu 152-FZ Toolkit

Простая инструкция для аккаунт-менеджеров Addu. Установка занимает 5 минут, делается один раз.

## Что нужно заранее

- Установлен Claude Code (если нет — см. https://docs.claude.com/en/docs/claude-code).
- Установлен Git для Windows (если нет — скачать на https://git-scm.com/download/win, поставить со стандартными настройками).

## Установка (5 минут, один раз)

### 1. Открой PowerShell или терминал

`Win+R` → `powershell` → Enter.

### 2. Создай папку для toolkit и скачай его

Скопируй и вставь команды по одной:

```powershell
mkdir C:\addu -ErrorAction SilentlyContinue
cd C:\addu
git clone https://github.com/StanislavKlodt/addu-152fz-toolkit.git
```

После этой команды у тебя на диске появится папка `C:\addu\addu-152fz-toolkit\` со всеми инструментами.

### 3. Создай папку для рабочих файлов клиентов

```powershell
mkdir C:\addu\clients -ErrorAction SilentlyContinue
```

Здесь будут лежать рабочие папки клиентов. Каждый клиент — отдельная подпапка.

## Как запускать (каждый день)

### Когда начинаешь работу с клиентом

Открой PowerShell, перейди в папку клиента и запусти Claude Code с подключённым toolkit'ом:

```powershell
cd C:\addu\clients
claude --plugin-dir C:\addu\addu-152fz-toolkit
```

В Claude Code проверь, что toolkit подцепился — напиши:

```
/help
```

Должны появиться три команды:
- `/addu-152fz-toolkit:addu-152fz-audit`
- `/addu-152fz-toolkit:addu-152fz-intake`
- `/addu-152fz-toolkit:addu-152fz-generate`

Если команды видны — всё работает. Дальше — по [README.md](README.md), раздел «Использование».

### Чтобы каждый раз не писать длинную команду

Создай ярлык на рабочем столе:

1. Правый клик на рабочем столе → Создать → Ярлык.
2. В поле «Расположение объекта» вставь:
   ```
   powershell -NoExit -Command "cd C:\addu\clients; claude --plugin-dir C:\addu\addu-152fz-toolkit"
   ```
3. Назови ярлык: `Addu Claude`.

Теперь двойной клик по ярлыку — и Claude Code запускается с подключённым toolkit'ом.

## Обновление toolkit

Когда выходит обновление, в PowerShell:

```powershell
cd C:\addu\addu-152fz-toolkit
git pull
```

Если в этот момент Claude Code открыт — внутри Claude напиши:

```
/reload-plugins
```

Готово, новая версия активна.

## Где лежат файлы клиентов

Claude складывает файлы относительно той папки, в которой запущен. Рекомендуем структуру:

```
C:\addu\
├── addu-152fz-toolkit\           ← сам toolkit (git clone)
│   ├── skills\
│   ├── README.md
│   └── INSTALL.md
└── clients\                       ← здесь работаешь с клиентами
    ├── 2026-05-18_18ga-ru\
    │   └── documents\
    │       └── 18ga-152fz\        ← Claude создаст автоматически
    │           ├── audit-findings.md
    │           ├── audit-18ga-ru.html
    │           ├── client-questionnaire.md
    │           ├── answers.md
    │           └── ... (после generate появятся остальные)
    ├── 2026-05-19_romashka-ru\
    └── ...
```

Каждый клиент — отдельная папка с датой и slug'ом. Перед запуском Claude переходи в папку клиента (`cd C:\addu\clients\2026-05-18_18ga-ru`), чтобы файлы создавались внутри неё.

## Slug — как именовать клиентов

Slug — это короткое имя клиента в kebab-case. Правила:

- из домена без `www` и `.ru`: `www.18ga.ru` → `18ga-ru`;
- если домен длинный — можно укоротить;
- никаких пробелов, заглавных букв и кириллицы.

## Что делать, если что-то пошло не так

1. **`git: command not found`** — установи Git: https://git-scm.com/download/win.
2. **`claude: command not found`** — Claude Code не установлен или не добавлен в PATH. Установи заново.
3. **`/help` не показывает команды toolkit'а** — ты не запустил Claude с флагом `--plugin-dir`. Закрой Claude и запусти заново с правильной командой (см. раздел «Когда начинаешь работу»).
4. **Claude задаёт уточняющие вопросы** — это нормально, отвечай.
5. **Всё сломалось** — напиши в чат поддержки Addu или Ивану Меньшову (`sales@addu.ru`).

## Что делать в первый раз

1. Установи Claude Code и Git (см. выше).
2. Сделай установку из раздела «Установка».
3. Создай ярлык на рабочем столе.
4. **Прогон на тестовом сайте**: возьми любой публичный сайт магазина (например, любой клиент из старой базы), создай тестовую папку `C:\addu\clients\test\`, запусти Claude и пройди весь конвейер: audit → intake → generate (с придуманными «ответами клиента»). Это занимает 20-30 минут и даёт понимание, как всё работает.
5. На реальном клиенте — действуй по [README.md](README.md).
