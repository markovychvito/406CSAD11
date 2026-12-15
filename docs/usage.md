# Використання Build Engineer

## Запуск у VS Code

1. Відкрий корінь репозиторію `406CSAD11` у VS Code з GitHub Copilot Chat.
2. У селекторі агентів обери **Build Engineer** (визначений у `.github/agents/build-engineer.agent.md`).
3. Для повного налаштування введи `/init`. За потреби передай назву та пакет, наприклад: `/init Створи проєкт hello-world у пакеті ua.lpnu.ki406`.
4. Або запускай окремі prompt commands: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`. Команди створення можна викликати лише після їхніх передумов; `/check` нічого не редагує.

Очікуваний артефакт після успішного `/init`: `target/hello.jar`, запуск якого друкує `Hello World`.

## Передумови локального запуску

Потрібні Git, JDK 21 (зокрема доступна команда `java`) і Maven (`mvn`) у `PATH`. Агент не встановлює їх автоматично. У PowerShell перевір:

```powershell
git --version
java -version
mvn -version
```

## Локальна перевірка в PowerShell

Із кореня створеного Maven-проєкту:

```powershell
mvn -B clean verify
if (-not (Test-Path .\target\hello.jar)) { throw "target/hello.jar not found" }
$output = & java -jar .\target\hello.jar
if ($LASTEXITCODE -ne 0) { throw "JAR execution failed with exit code $LASTEXITCODE" }
if (($output -join "`n") -cne "Hello World") { throw "Unexpected JAR output: $output" }
git ls-files -- target/
git status --short
```

Успіх: Maven тести проходять, JAR існує, його вивід дорівнює точно `Hello World`, а `git ls-files -- target/` не повертає відстежуваних артефактів.

## Локальна перевірка в Git Bash

```bash
bash ./ci.sh
git ls-files -- target/
git status --short
```

`ci.sh` виконує `mvn -B clean verify`, перевіряє `target/hello.jar`, запускає його та перевіряє точний вивід.

## Перевірка у Windows через batch

У PowerShell із кореня проєкту:

```powershell
.\ci.bat
```

Або з `cmd.exe`:

```bat
ci.bat
```

Скрипт завершується ненульовим кодом, якщо Maven build/test, перевірка JAR або очікуваний вивід не проходять. Усі Maven-команди запускаються локальними скриптами, а не дублюються в GitHub Actions YAML.
