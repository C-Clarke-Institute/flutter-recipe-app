# Savor

Flutter recipe app based on `screen_mockups.png`. Run `flutter pub get` and
`flutter run`. State is managed with Provider and navigation uses named routes.

## Structure

- `lib/core`: theme, colors and asset mappings
- `lib/models`: typed DummyJSON recipe data
- `lib/services`: HTTP recipe service
- `lib/providers`: recipe browsing, favorites, history and cooking session state
- `lib/routes`: named routes and recipe argument checks
- `lib/screens`: welcome, onboarding, tabs, detail, ingredients and cooking
- `lib/widgets`: reusable cards, buttons, icons, search and ingredient rows
- `assets`: supplied Savor visual kit, declared in `pubspec.yaml`

Layouts follow the mockup while recipe photos, names, ingredients, ratings,
servings and instructions come from DummyJSON. The API does not provide
ingredient quantities, so the app displays original ingredient strings without
inventing measurements. Local step photos are used only for matching pasta
instructions. The mockup's profile portrait is not supplied as a separate asset,
so the profile uses an avatar placeholder. Favorites and cooking history
currently last for the app session.

## Verification

Run `flutter analyze` and `flutter test`. Widget tests cover the welcome flow,
recipe saving, ingredient checking, cooking completion, history, search,
category filtering, API errors and compact introduction layouts.
