# Gemini Patcher — Homebrew

Установка / Install:

```sh
brew install jusseauunix/tap/gemini-patcher
```

Открыть приложение / Open the app:

```sh
gemini-patcher
```

Проверить, применить или снять патч / Check, apply or remove the patch:

```sh
gemini-patcher status
gemini-patcher apply
gemini-patcher undo
```

Требуется macOS 15+, Apple Silicon и инструменты разработчика Apple со Swift.
Homebrew собирает приложение локально из исходников, устанавливает приложение
в свою папку `libexec` и добавляет команду в `bin`. При установке Homebrew
не меняет DNS и не запрашивает пароль администратора. Пароль требуется только
для явного применения или снятия DNS-правила.

Requires macOS 15+, Apple Silicon, and Apple developer tools providing Swift.
Homebrew builds the app locally from source, places it in its own `libexec`
directory, and installs the command in `bin`. Installation does not change DNS
or ask for administrator authorization. Applying or removing the DNS rule is
an explicit action that requires administrator authorization.

Патч использует уже установленную DNS-службу Antigravity Bypass Russia.
Приложение Gemini не изменяется. Зелёный статус подтверждает локальную настройку
и работу службы; доступность ответов Google проверяется в самом Gemini.

The patch requires the existing Antigravity Bypass Russia DNS service. It does
not modify Gemini. Green status confirms local configuration and service
health; actual Google responses must be checked in Gemini.

[Исходники и DMG / Source and DMG](https://github.com/jusseauunix/gemini-patcher)
