---
name: create-actions
description: Створити кросплатформний GitHub Actions workflow.
agent: build-engineer
---

Використай skill `github-actions` і створи `.github/workflows/ci.yml` згідно з усіма його вимогами.

**Передумови:** Існують `pom.xml`, `ci.sh` та `ci.bat`; перевірка локального build завершилася успішно.

**Дії:** Застосуй `github-actions`: тригери на push і pull request у `develop`/`master`, одна job, точна матриця трьох ОС, Temurin 21, Maven cache, OS-умовний виклик CI-скрипту й upload artifact. Не вбудовуй Maven-команди у YAML.

**Очікувані файли:** `.github/workflows/ci.yml`.

**Перевірки:** Перевір матрицю на точні три значення без додаткових ОС, перелік тригерів і гілок, setup-java, умови запуску скрипту та шлях artifact.

**Помилка:** Якщо немає передумови або workflow не відповідає матриці/скриптам, повідом конкретну причину та зупинись. Не заявляй, що CI готовий.
