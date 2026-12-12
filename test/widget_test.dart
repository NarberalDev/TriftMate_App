import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter/services.dart';
import 'package:flutter_application_1/data/dummy_products.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  test('every dummy product has a bundled image', () async {
    expect(dummyProducts, hasLength(24));
    for (final product in dummyProducts) {
      expect(product.hasLocalImage, isTrue, reason: product.title);
      await rootBundle.load(product.imageUrl);
    }
  });

  testWidgets('onboarding navigates to login and home shows dummy products', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to ThriftMate!'), findsOneWidget);

    await tester.tap(find.text('Login / Register'));
    await tester.pumpAndSettle();
    expect(find.text('Chicken Geprek Solo'), findsOneWidget);
    expect(find.text('Linen Jacket Neutral'), findsOneWidget);

    await tester.tap(find.text('Linen Jacket Neutral'));
    await tester.pumpAndSettle();
    expect(find.text('Item Details'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chat_bubble_outline));
    await tester.pumpAndSettle();
    expect(find.text('DISCUSSING THIS ITEM'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Interested in this item');
    await tester.tap(find.byIcon(Icons.send_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Interested in this item'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(1000, 800);
    await tester.pumpAndSettle();
    expect(find.text('Item Details'), findsOneWidget);
    await tester.tap(find.textContaining('Buy Now'));
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    await tester.pumpAndSettle();
  });

  testWidgets('home navigation opens search and profile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login / Register'));
    await tester.pumpAndSettle();

    tester.view.physicalSize = const Size(1000, 800);
    await tester.pumpAndSettle();
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.text('24 items'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    expect(find.text('Filter & Sort'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sell'));
    await tester.pumpAndSettle();
    expect(find.text('List an Item'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Orders'));
    await tester.pumpAndSettle();
    expect(find.text('Your Orders'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();
    expect(find.text('Your Favorites'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Your Profile'), findsOneWidget);
    expect(find.text('Chicken Geprek Solo'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings_outlined).first);
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Chicken Geprek Solo'), findsOneWidget);
  });

  testWidgets('home search and settings notification state update', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login / Register'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'denim');
    await tester.pumpAndSettle();
    expect(find.text('Denim Shorts'), findsOneWidget);
    expect(find.text('Linen Jacket Neutral'), findsNothing);

    await tester.enterText(find.byType(TextField).first, 'no-such-item');
    await tester.pumpAndSettle();
    expect(find.text('No matching items'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pumpAndSettle();
    expect(find.text('Freshly thrifted'), findsOneWidget);
    expect(find.text('Linen Jacket Neutral'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.settings_outlined).first);
    await tester.pumpAndSettle();

    expect(find.text('On'), findsOneWidget);
    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Off'), findsOneWidget);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('On'), findsOneWidget);
  });
}
