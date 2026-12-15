---
name: github-actions
description: Створює кросплатформний GitHub Actions CI workflow для Maven-проєкту.
---

# GitHub Actions

Створи або обережно онови `.github/workflows/ci.yml`. Збережи інші workflow і наявні корисні налаштування; повторний запуск не повинен додавати повторні jobs або кроки.

## Вхід

- Проєкт має містити `pom.xml`, `ci.sh` і `ci.bat`.
- Цільові гілки: `develop` та `master`.
- JDK: Temurin 21.

## Дії

1. Створи один workflow з тригерами `push` і `pull_request` до `develop` та `master`.
2. Додай одну job із `strategy.matrix.os` рівно з трьома значеннями: `ubuntu-latest`, `windows-latest`, `macos-latest`.
3. Додай кроки `actions/checkout@v7`, `actions/setup-java@v6` (distribution `temurin`, Java `21`, Maven cache) і виклик локального скрипту: `bash ./ci.sh` на Linux/macOS, `.\ci.bat` на Windows.
4. Завантаж `target/hello.jar` як artifact через `actions/upload-artifact@v7` із назвою, що розрізняє ОС matrix. Налаштуй відсутній JAR як помилку.
5. Команди збирання не дублюй у YAML: єдине місце запуску Maven — `ci.sh`/`ci.bat`.
6. Використовуй актуальні мажорні версії офіційних GitHub Actions; перевіряй анотації job на попередження про застарілість після запуску workflow.

## Очікувані файли

- `.github/workflows/ci.yml`

## Перевірка

Перевір синтаксис і логіку workflow: push/pull_request на обидві гілки; одна job; матриця `os` містить рівно потрібні три унікальні ОС; setup-java використовує Temurin 21 та Maven cache; скрипт викликається залежно від ОС; artifact бере `target/hello.jar`; у YAML немає команд Maven build/verify.
Перевір, що версії офіційних actions актуальні, а анотації job не містять попереджень про застарілість.

## Приклад входу та результат

Вхід: підготовлені `ci.sh`, `ci.bat` і Maven-проєкт.

Очікуваний результат: workflow запускається на Ubuntu, Windows і macOS для push та pull request у `develop` і `master`, перевіряє проєкт скриптом відповідної ОС і завантажує JAR, використовуючи актуальні версії офіційних actions без попереджень про застарілість.

## Типовий сценарій помилки

Якщо скрипт або POM ще не створено, зупинись із повідомленням, який prerequisite відсутній; не створюй обхідні команди Maven у YAML і не повідомляй про готовність workflow, доки його передумови не виконані.
