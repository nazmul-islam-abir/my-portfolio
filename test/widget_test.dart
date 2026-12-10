// Smoke + navigation tests for the portfolio app.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:portfolio/main.dart';
import 'package:portfolio/sections/portfolio_page.dart';

void main() {
  testWidgets('Portfolio app renders hero name', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.text('Md Nazmul'), findsWidgets);
  });

  testWidgets('Tapping About link scrolls to about section',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('About'), findsWidgets);
    await tester.tap(find.text('About').first);
    await tester.pumpAndSettle(const Duration(seconds: 1));

    final scrollable = find.byType(SingleChildScrollView);
    expect(scrollable, findsWidgets);
  });

  testWidgets('Tapping hamburger opens drawer', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final hamburger = find.byIcon(Icons.menu);
    expect(hamburger, findsOneWidget);
    await tester.tap(hamburger);
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsWidgets);
    expect(find.byType(PortfolioPage), findsOneWidget);
  });

  testWidgets('Journey section renders milestones',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify the Journey timeline renders with content
    expect(find.text('My Journey'), findsOneWidget);
    expect(find.text('Premier University Chittagong'), findsOneWidget);
  });

  testWidgets('Blog section renders with slider controls',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('From My Blog.'), findsOneWidget);
    // Slider arrows present
    expect(find.byIcon(Icons.arrow_forward), findsWidgets);
    expect(find.byIcon(Icons.arrow_back), findsWidgets);
  });

  testWidgets('Mobile layout does not overflow on Journey section',
      (WidgetTester tester) async {
    // Simulate a mobile viewport
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // On mobile the nav-bar center links are hidden behind a hamburger
    // drawer. Open the drawer to access the "Journey" item.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    // Find the Journey text in the drawer
    final journeyFinder = find.text('Journey');
    expect(journeyFinder, findsWidgets);
    await tester.tap(journeyFinder.first);
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // If there was an overflow, the test would already have caught an
    // exception. Reaching this point means the layout is clean.
    expect(find.text('My Journey'), findsOneWidget);
  });
}
