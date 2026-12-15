---
name: build-and-test
description: Налаштовує Java 21, JUnit 5, виконуваний Maven JAR та локальні CI-скрипти.
---

# Build and Test

Онови Maven build так, щоб застосунок тестувався та пакувався в `target/hello.jar`. Інтегруй зміни в наявний `pom.xml` без повторних plugins, залежностей або інших секцій. Не перезаписуй файли, що містять корисні зміни.

## Вхід

- Створена Maven-структура та пакет із skill `project-scaffold`.
- Назва головного класу `App` і клас калькулятора `Calculator`. Стандартний пакет — `ua.lpnu.ki406`.

## Дії

1. Переконайся, що `pom.xml`, `App.java` і `Calculator.java` існують та узгоджені за пакетом.
2. Налаштуй у `pom.xml` `maven-compiler-plugin` з `<release>21</release>`, JUnit Jupiter версії 5 як тестову залежність, `maven-surefire-plugin` для запуску JUnit 5 і `maven-jar-plugin` із маніфестом `Main-Class` (`<package>.App`). Налаштуй Maven `<finalName>hello</finalName>`, щоб JAR створювався як `target/hello.jar`. Використовуй сумісні стабільні версії plugins та уникай дублювання конфігурації.
3. Створи `src/test/java/<package-path>/CalculatorTest.java`. Додай JUnit 5 тестовий метод із точною назвою `BasicAddition`, який перевіряє додавання, наприклад `2 + 3 = 5`. Зберігай Java-іменування класу й пакета коректним.
4. Створи `ci.sh` та `ci.bat`. Обидва скрипти повинні:
   - запускати `mvn -B clean verify` і зупинятися з помилкою при невдалому коді завершення;
   - у `.bat`-скриптах викликати Maven як `call mvn -B clean verify`, щоб batch-файл продовжив виконання після `mvn.cmd`;
   - перевіряти існування `target/hello.jar`;
   - запускати JAR через `java -jar target/hello.jar`;
   - перевіряти, що програма вивела точно `Hello World`, і завершуватися з ненульовим кодом і зрозумілим повідомленням у разі помилки.
5. Не створюй GitHub Actions workflow — його створює skill `github-actions`.

## Очікувані файли

- Оновлений `pom.xml`
- `src/test/java/ua/lpnu/ki406/CalculatorTest.java`
- `ci.sh`
- `ci.bat`

Шлях тесту відповідає фактичному пакету, якщо він відрізняється від стандартного.

## Перевірка

Виконай `mvn -B clean verify`, перевір наявність `target/hello.jar` і запусти його. Переконайся, що JUnit виявив і виконав тест `BasicAddition`, а stdout JAR дорівнює рівно `Hello World`. Запускай локальні CI-скрипти окремими простими командами `cmd.exe /c .\ci.bat` і `bash ci.sh` (bash — Git Bash). Для кожного скрипту перевір і код завершення, і рядок `Build and JAR output verified.` у виводі. Якщо скрипт не вдалося запустити, вважай етап проваленим, а не пропущеним.

## Приклад входу та результат

Вхід: Maven-проєкт із `App` і `Calculator` у пакеті `ua.lpnu.ki406`.

Очікуваний результат: один тест `BasicAddition` проходить; `mvn -B clean verify` створює виконуваний `target/hello.jar`; `ci.sh` або `ci.bat` перевіряє збірку та повідомляє про помилку при невідповідному виводі.

## Типовий сценарій помилки

Якщо відсутній JDK 21, Maven або збірка завершується помилкою, покажи фактичну причину й команду, що не пройшла. Не підмінюй тест успішним результатом, не приховуй помилки процесу та не встановлюй інструменти без запиту.
