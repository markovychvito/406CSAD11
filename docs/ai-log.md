# Журнал AI-агента

## Запит

Підготувати в репозиторії `406CSAD11` агента Build Engineer для GitHub Copilot у VS Code (варіант 5, №11, КІ-406, Маркович Віталій Віталійович). Параметри майбутнього проєкту: Java 21, Maven, JUnit 5; Hello World-клас `App`, додавання з тестом `BasicAddition`, виконуваний `target/hello.jar`. Сам програмний проєкт під час цього етапу не створювати.

## Створено

- Agent manifest у `.github/agents/`.
- Три skills: `project-scaffold`, `build-and-test`, `github-actions`.
- Шість prompt commands: `git-init`, `create-project`, `create-build`, `create-actions`, `check`, `init`.
- Документацію архітектури, використання, цей журнал і кореневий README агента.

## Рішення

- Розділити створення структури, Maven build/test і GitHub Actions на незалежні skills із явними входами та перевірками.
- Використовувати локальні `ci.sh`/`ci.bat` як єдине місце команд Maven для локального запуску та CI.
- Оркеструвати етапи послідовно; при першій помилці зупинятися та звітувати без хибного успіху.
- Зробити повторні запуски безпечними для наявних файлів і конфігурації.
- Не створювати `pom.xml`, Java-класи чи інші файли майбутнього програмного проєкту в межах підготовки агента.

## Виправлення init

- **Помилка 1:** перевірки `ci.bat` і `ci.sh` не виконувалися, бо попередні команди запуску були складними PowerShell-ланцюжками, а невдалий запуск не позначав етап як провалений. **Причина:** інструкції не вимагали запуску скриптів як окремих простих команд і перевірки фактичного результату. **Виправлення:** в skill `build-and-test` та командах `create-build` і `check` задані окремі `cmd.exe /c ci.bat` і `bash ci.sh` (Git Bash); обидва мають завершитися успішно та вивести `Build and JAR output verified.`, інакше перевірка провалена.
- **Помилка 2:** ручний запуск `ci.bat` завершувався після Maven, не доходячи до перевірок JAR. **Причина:** Windows запускає Maven через `mvn.cmd`, а виклик іншого batch-файлу без `call` передає йому керування й не повертається. **Виправлення:** правило додано до skill, а команда у `ci.bat` змінена на `call mvn -B clean verify`.
- **Перевірка виправлень:** `bash ci.sh` завершився з кодом 0 і вивів `Build and JAR output verified.`; Maven виконав `BasicAddition` (1 тест, без помилок). Початковий виклик `cmd.exe /c ci.bat` завершився кодом 1 до запуску скрипту (`ci.bat` не розпізнано з PowerShell); повторний окремий виклик `cmd.exe /c .\ci.bat` завершився з кодом 0 і вивів `Build and JAR output verified.`. Batch-файл дійшов до перевірки JAR після `call mvn`.

## Виправлення, виявлені командою check

- **Навмисна поломка matrix:** зі списку `matrix.os` у `.github/workflows/ci.yml` було вилучено `windows-latest`. Повторна перевірка за командою `check` виявила, що матриця не містить рівно трьох необхідних ОС.
- **Виправлення matrix:** повернено `windows-latest`; матриця містить рівно `ubuntu-latest`, `windows-latest` і `macos-latest`. Інші налаштування workflow не змінювалися.
- **Виправлення запуску batch:** у `.github/prompts/check.prompt.md`, `.github/prompts/create-build.prompt.md` і `.github/skills/build-and-test/SKILL.md` команду `cmd.exe /c ci.bat` замінено на `cmd.exe /c .\ci.bat`, щоб PowerShell передавав cmd явний шлях до файлу.

## Повторний запуск і документація CLI

- **Повторний запуск `init`:** оркестратор `init` повторно запущено для проєкту `hello` у пакеті `ua.lpnu.ki406`. Запуск підтвердив ідемпотентність: змін у файлах не було.
- **Документація CLI:** у `docs/usage.md` додано точні PowerShell-команди для запуску `init` і `check` через GitHub Copilot CLI з дозволами потрібних інструментів і заборонами для push, commit та видалення файлів; у `README.md` додано посилання на цей розділ.

## Застарілі GitHub Actions

- **Помилка:** workflow CI використовував `actions/checkout@v4`, `actions/setup-java@v4` і `actions/upload-artifact@v4`. Усі три job завершилися успішно на Ubuntu, Windows і macOS, але їхні анотації попереджали про застарілий Node.js 20; `setup-java@v4` також повідомляв про припинення оновлень.
- **Причина:** модель згенерувала застарілі версії з навчальних даних.
- **Виправлення:** `.github/workflows/ci.yml` оновлено до `actions/checkout@v7`, `actions/setup-java@v6` і `actions/upload-artifact@v7`. У `.github/skills/github-actions/SKILL.md` додано вимогу використовувати актуальні мажорні версії офіційних actions і перевіряти анотації job на попередження про застарілість.
