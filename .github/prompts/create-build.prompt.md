---
name: create-build
description: Налаштувати Maven build, JUnit 5, виконуваний JAR і CI-скрипти.
agent: build-engineer
---

Використай skill `build-and-test`. Дотримуйся його вимог до Java 21, JUnit 5, тестового методу `BasicAddition`, `target/hello.jar`, `ci.sh` та `ci.bat`.

**Передумови:** Існують `pom.xml`, `App.java` та `Calculator.java`; Maven і JDK 21 доступні.

**Дії:** Застосуй `build-and-test`, не дублюй POM plugins/dependencies, виконай описані ним перевірки. Не створюй GitHub Actions workflow.

**Очікувані файли:** Оновлений `pom.xml`, `src/test/java/<package-path>/CalculatorTest.java`, `ci.sh`, `ci.bat`.

**Перевірки:** `mvn -B clean verify`; існування `target/hello.jar`; виконання JAR і точний stdout `Hello World`; успішний локальний скрипт для доступної ОС.

**Помилка:** Якщо передумова відсутня, тест/збірка/запуск не проходить, зупинись і назви конкретну помилку. Не переходь до створення workflow й не маскуй невдалий exit code.
