# Savor — Flutter visual asset kit

A Flutter-ready asset library based on the Savor recipe app UI mockups. Assets are grouped by role and have descriptive filenames.

## Includes
- **Branding:** 1024px app icon (PNG + SVG), horizontal wordmark, onboarding food hero and promotional banner
- **Recipes:** 18 sample JPG food thumbnails / wide recipe photos
- **Steps:** 4 illustrated example cooking-step photos, for the pasta walkthrough
- **Ingredients:** 12 small PNG illustrations with transparency
- **Onboarding:** 3 illustrations
- **Empty states:** 3 illustrations
- **Backgrounds:** 5 atmosphere/pattern samples
- **Icons:** 25 outline SVG symbols in dark and orange, paired with PNG versions
- **Design:** color JSON, original asset design board, complete screen concept board
- **Flutter:** `lib/savor_assets.dart` with asset path constants

## Important image quality notes
This asset kit was extracted from AI-created UI design sheets and previous screen mockups, then separated into reusable files. Some thumbnails and ingredient illustrations were originally small and resized for convenient integration; they should not be treated as full-resolution stock photography. The recipe images are illustrative mockup content, **not the canonical image URLs or exact recipes from DummyJSON**. For the finished app's main feed, use `Image.network(recipe.image)` from DummyJSON; local photos are suitable for onboarding, placeholders and UI prototyping.

## Add to pubspec.yaml
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/branding/
    - assets/recipes/
    - assets/ingredients/
    - assets/steps/
    - assets/backgrounds/
    - assets/illustrations/onboarding/
    - assets/illustrations/empty_states/
    - assets/icons/png/
```

The SVG versions can be displayed with `flutter_svg` (`flutter pub add flutter_svg`) and `SvgPicture.asset('assets/icons/svg/home_orange.svg')`. If using SVG, add `assets/icons/svg/` to the pubspec.yaml assets list.

### Flutter examples
```dart
Image.asset(SavorAssets.creamyGarlicPasta, fit: BoxFit.cover)
Image.asset(SavorAssets.onboardingFoodHero, fit: BoxFit.cover)
Image.asset(SavorAssets.noRecipes, width: 220)
```

For network-driven recipes:
```dart
Image.network(recipe.image, fit: BoxFit.cover,
  errorBuilder: (_, __, ___) => Image.asset(SavorAssets.creamyGarlicPasta),
)
```

## Suggested style
- Primary orange: `#FF6A00`
- Accent orange: `#FF8F3D`
- Background: `#FFF9F4`
- Main dark: `#2E2E2E`
- Heading font: Poppins SemiBold (install separately; no font files in this kit)
- Typical card radius: 16-20dp
- Pill radius: 24-30dp

## Licensing / origin
Illustrative images were generated for this app mockup. Vector UI icons and branding in this kit are independently constructed geometric icons. No external font files are distributed.
