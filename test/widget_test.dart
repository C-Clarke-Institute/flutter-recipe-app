import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:food_reciepe/main.dart';
import 'package:food_reciepe/routes/app_routes.dart';
import 'package:food_reciepe/services/recipe_service.dart';

RecipeService service({bool fail = false}) => RecipeService(
  client: MockClient(
    (request) async => http.Response(
      jsonEncode({
        'recipes': [
          {
            'id': 1,
            'name': 'Creamy Garlic Pasta',
            'image': 'https://example.com/pasta.jpg',
            'ingredients': [
              'Spaghetti',
              'Garlic',
              'Parmesan cheese',
              'Olive oil',
              'Fresh parsley',
            ],
            'instructions': [
              'Boil the spaghetti until al dente.',
              'Heat the garlic in olive oil.',
              'Make the sauce.',
              'Mix in the parmesan cheese.',
              'Toss the pasta with the sauce.',
              'Serve with fresh parsley.',
            ],
            'rating': 4.8,
            'cookTimeMinutes': 15,
            'prepTimeMinutes': 10,
            'servings': 2,
            'mealType': ['Lunch', 'Dinner'],
            'cuisine': 'Italian',
            'difficulty': 'Easy',
          },
          {
            'id': 2,
            'name': 'Fluffy Pancakes',
            'image': 'https://example.com/pancakes.jpg',
            'ingredients': ['Flour', 'Eggs'],
            'instructions': ['Mix the batter.', 'Cook the pancakes.'],
            'rating': 4.6,
            'cookTimeMinutes': 15,
            'prepTimeMinutes': 5,
            'servings': 2,
            'mealType': ['Breakfast'],
          },
        ],
      }),
      fail ? 503 : 200,
    ),
  ),
);

Future<void> phone(
  WidgetTester tester, {
  Size size = const Size(390, 844),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Welcome and introduction lead to the mockup home layout', (
    tester,
  ) async {
    await phone(tester);
    await tester.pumpWidget(SavorApp(recipeService: service()));
    await tester.pumpAndSettle();
    expect(find.text('Savor'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Delicious'), findsOneWidget);
    await tester.tap(find.byTooltip('Next introduction'));
    await tester.pumpAndSettle();
    expect(find.text('Follow Simple'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Popular Recipes'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Save a recipe, check ingredients, finish cooking and see history',
    (tester) async {
      await phone(tester);
      await tester.pumpWidget(
        SavorApp(recipeService: service(), initialRoute: AppRoutes.home),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Save recipe').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Favorites').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Creamy Garlic Pasta').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('View all').last);
      await tester.tap(find.text('View all').last);
      await tester.pumpAndSettle();
      expect(find.text('Ingredients'), findsOneWidget);
      await tester.tap(find.text('Garlic'));
      await tester.pump();
      expect(
        tester.widget<Text>(find.text('Garlic')).style?.decoration,
        TextDecoration.lineThrough,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Start Cooking'));
      await tester.pumpAndSettle();
      expect(find.text('1 / 6'), findsOneWidget);
      for (var index = 0; index < 5; index++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }
      expect(find.text('6 / 6'), findsOneWidget);
      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();
      expect(find.text('Made with love!'), findsOneWidget);
      await tester.tap(find.text('Enjoy'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Profile').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cooking History'));
      await tester.pumpAndSettle();
      expect(find.text('Creamy Garlic Pasta'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Home search and category tiles open filtered exploration', (
    tester,
  ) async {
    await phone(tester);
    await tester.pumpWidget(
      SavorApp(recipeService: service(), initialRoute: AppRoutes.home),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Breakfast').first);
    await tester.tap(find.text('Breakfast').first);
    await tester.pumpAndSettle();
    expect(find.text('Fluffy Pancakes'), findsOneWidget);
    expect(find.text('Creamy Garlic Pasta'), findsNothing);
    await tester.tap(find.text('All').first);
    await tester.tap(find.byTooltip('Search recipes'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'garlic');
    await tester.pumpAndSettle();
    expect(find.text('Creamy Garlic Pasta'), findsOneWidget);
    expect(find.text('Fluffy Pancakes'), findsNothing);
  });

  testWidgets('API failure shows an actionable retry', (tester) async {
    await phone(tester);
    await tester.pumpWidget(
      SavorApp(
        recipeService: service(fail: true),
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Couldn’t load recipes'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in [
    const Size(320, 568),
    const Size(390, 844),
    const Size(600, 800),
  ]) {
    testWidgets('Introduction fits ${size.width} x ${size.height}', (
      tester,
    ) async {
      await phone(tester, size: size);
      await tester.pumpWidget(
        SavorApp(recipeService: service(), initialRoute: AppRoutes.onboarding),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Next introduction'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
