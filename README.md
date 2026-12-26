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
flutter run -d chrome
```

Апликацијата се стартува во Chrome. Потребен е Flutter SDK и инсталиран
Google Chrome.

## Структура

- `lib/models/` – модели за категории и рецепти
- `lib/screens/` – екрани за категории, јадења и детали
- `lib/services/` – повици кон TheMealDB API
- `lib/widgets/` – картички за категории и јадења


<img width="1912" height="1015" alt="image" src="https://github.com/user-attachments/assets/653805ea-fb6a-4aaa-b960-0afeceb0771d" />
<img width="452" height="432" alt="image" src="https://github.com/user-attachments/assets/96d7cfec-ebe3-4366-93c9-a6095bec048f" />
<img width="1917" height="836" alt="image" src="https://github.com/user-attachments/assets/b91a6b51-4594-4bda-8cc2-2dff105e71d6" />
<img width="1917" height="987" alt="image" src="https://github.com/user-attachments/assets/57598d01-4aba-48cb-a322-001f90aec388" />
<img width="1917" height="1020" alt="image" src="https://github.com/user-attachments/assets/83f66dc0-0517-47f1-be34-5b2cb2742603" />
<img width="1917" height="1025" alt="image" src="https://github.com/user-attachments/assets/b70adb7d-0293-4e2a-b585-f713870b574b" />

