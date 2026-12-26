# Рецепти

Flutter апликација за пребарување рецепти користејќи го API-то на
[TheMealDB](https://www.themealdb.com/api.php).

## Функционалности

- Преглед и пребарување категории со слика и опис
- Јадења во grid-приказ по избрана категорија
- Пребарување јадења во категоријата
- Детали за рецепт: слика, состојки, инструкции и YouTube линк
- Рандом рецепт од AppBar

## Стартување

Потребни се Flutter SDK и соодветна алатка за избраната платформа.

```powershell
flutter pub get
flutter run
```

За Windows е потребен Visual Studio 2022 со workload **Desktop development
with C++** и овозможен Windows Developer Mode.

## Структура

- `lib/models/` – модели за категории и рецепти
- `lib/screens/` – екрани за категории, јадења и детали
- `lib/services/` – повици кон TheMealDB API
- `lib/widgets/` – картички за категории и јадења
