# Build Engineer — варіант 5

**Студент:** Маркович Віталій Віталійович  
**Група:** КІ-406  
**Варіант:** 5 (№11 у списку групи)

## Опис

Цей репозиторій містить AI-агента Build Engineer для GitHub Copilot у VS Code, його skills, prompt commands і документацію. Агент створює кросплатформний Java 21 Maven-проєкт із JUnit 5: клас `App` виводить `Hello World`, `Calculator` додає числа, а `BasicAddition` перевіряє додавання. Maven створює виконуваний `target/hello.jar`, який запускається як `java -jar target/hello.jar`.

## Java-проєкт

Використовуються Java 21 та Maven. Для компіляції виконай `mvn -B clean verify`; після складання запусти застосунок командою `java -jar target/hello.jar`.

## Запуск агента

Відкрий репозиторій у VS Code, обери **Build Engineer** у Copilot Chat і введи `/init`. Оркестратор послідовно перевірить Git, створить структуру, налаштує build і GitHub Actions та виконає фінальні перевірки. Деталі й локальні команди: [docs/usage.md](docs/usage.md).

Для запуску агента в GitHub Copilot CLI див. [розділ «Запуск через GitHub Copilot CLI»](docs/usage.md#запуск-через-github-copilot-cli).

Доступні команди: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`, `/init`.
