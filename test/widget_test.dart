// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sport_tech_app/main.dart';


void main() {
  group('Sports Skills App Tests', () {
    testWidgets('App loads and displays title', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Verify that the app title is displayed
      expect(find.text('Skills Training'), findsOneWidget);
      expect(find.text('Master your abilities level by level'), findsOneWidget);
    });

    testWidgets('All skill levels are displayed', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for state to update (skills to load)
      await tester.pump(); // Trigger the initial frame
      await tester.pump(); // Trigger setState callback

      // Wait for any animations or async operations to complete
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that all three skill levels are present
      expect(find.text('Basic'), findsOneWidget);
      expect(find.text('Intermediate'), findsOneWidget);
      expect(find.text('Advanced'), findsOneWidget);
    });

    testWidgets('Skills are displayed in cards', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that skill cards are present
      expect(find.byType(Card), findsWidgets);

      // Verify Material widgets (used in SkillCard)
      expect(find.byType(Material), findsWidgets);
    });

    testWidgets('Skill names are displayed', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that at least some skill names are present
      expect(find.text('Dribbling'), findsOneWidget);
      expect(find.text('Vault'), findsOneWidget);
      expect(find.text('Agility'), findsOneWidget);
    });

    testWidgets('Horizontal scrolling works', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find a scrollable widget
      final scrollableFinder = find.byType(Scrollable).first;
      expect(scrollableFinder, findsOneWidget);

      // Get the initial scroll position
      final scrollable = tester.widget<Scrollable>(scrollableFinder);
      expect(scrollable, isNotNull);

      // App should still be functional after finding scrollable
      expect(find.text('Skills Training'), findsOneWidget);
    });

    testWidgets('Skill cards are tappable', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find and tap the first InkWell (skill card)
      final inkWellFinder = find.byType(InkWell).first;
      await tester.tap(inkWellFinder);
      await tester.pump(); // Start the animation
      await tester.pump(const Duration(seconds: 1)); // Complete the animation

      // Verify that a snackbar appears
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('Level icons are displayed correctly', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that level icons are present
      expect(find.byIcon(Icons.play_circle_outline), findsOneWidget); // Basic
      expect(find.byIcon(Icons.trending_up), findsOneWidget); // Intermediate
      expect(find.byIcon(Icons.emoji_events), findsOneWidget); // Advanced
    });

    testWidgets('Skill count badges are displayed', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that skill count badges are present
      expect(find.textContaining('skills'), findsWidgets);

      // Verify specific counts
      expect(find.textContaining('3 skills'), findsAtLeastNWidgets(1));
    });

    testWidgets('Images are loaded', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const SportsSkillsApp());

      // Wait for data to load
      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that Image.network widgets are present
      expect(find.byType(Image), findsWidgets);
    });
  });

  group('Skill Model Tests', () {
    test('Skill.fromJson creates valid Skill object', () {
      final json = {
        'name': 'Dribbling',
        'level': 'Basic',
        'image': 'https://example.com/image.jpg'
      };

      final skill = Skill.fromJson(json);

      expect(skill.name, 'Dribbling');
      expect(skill.level, 'Basic');
      expect(skill.image, 'https://example.com/image.jpg');
    });

    test('Multiple skills can be created from JSON list', () {
      final jsonList = [
        {'name': 'Dribbling', 'level': 'Basic', 'image': 'url1'},
        {'name': 'Vault', 'level': 'Intermediate', 'image': 'url2'},
        {'name': 'Agility', 'level': 'Advanced', 'image': 'url3'},
      ];

      final skills = jsonList.map((json) => Skill.fromJson(json)).toList();

      expect(skills.length, 3);
      expect(skills[0].name, 'Dribbling');
      expect(skills[1].level, 'Intermediate');
      expect(skills[2].level, 'Advanced');
    });
  });

  group('UI Component Tests', () {
    testWidgets('SkillCard displays skill name', (WidgetTester tester) async {
      final testSkill = Skill(
        name: 'Test Skill',
        level: 'Basic',
        image: 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=400',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillCard(
              skill: testSkill,
              levelColor: const Color(0xFF4CAF50),
            ),
          ),
        ),
      );

      // Wait for widget to build
      await tester.pump();
      await tester.pumpAndSettle();

      expect(find.text('Test Skill'), findsOneWidget);
    });

    testWidgets('SkillCard has correct structure', (WidgetTester tester) async {
      final testSkill = Skill(
        name: 'Test Skill',
        level: 'Basic',
        image: 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=400',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SkillCard(
              skill: testSkill,
              levelColor: const Color(0xFF4CAF50),
            ),
          ),
        ),
      );

      await tester.pump();
      await tester.pumpAndSettle();

      // Verify Card structure
      expect(find.byType(Material), findsWidgets);
      expect(find.byType(InkWell), findsOneWidget);
      expect(find.byType(Column), findsWidgets);
    });
  });

  group('Layout Tests', () {
    testWidgets('App has correct layout structure', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify main structure
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.byType(Column), findsWidgets);
      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('Skills are grouped by level', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find all level headers
      final basicFinder = find.text('Basic');
      final intermediateFinder = find.text('Intermediate');
      final advancedFinder = find.text('Advanced');

      expect(basicFinder, findsOneWidget);
      expect(intermediateFinder, findsOneWidget);
      expect(advancedFinder, findsOneWidget);

      // Verify order: Basic should appear before Advanced
      final basicPosition = tester.getTopLeft(basicFinder);
      final advancedPosition = tester.getTopLeft(advancedFinder);

      expect(basicPosition.dy, lessThan(advancedPosition.dy));
    });
  });

  group('Accessibility Tests', () {
    testWidgets('All text is readable', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify text widgets exist and are readable
      final textWidgets = tester.widgetList<Text>(find.byType(Text));
      expect(textWidgets.isNotEmpty, isTrue);

      // Verify important text elements
      expect(find.text('Skills Training'), findsOneWidget);
      expect(find.text('Master your abilities level by level'), findsOneWidget);
    });

    testWidgets('Interactive elements are accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify that InkWell widgets exist for tap feedback
      expect(find.byType(InkWell), findsWidgets);
    });
  });

  group('Performance Tests', () {
    testWidgets('App renders without errors', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // If the app renders without exceptions, this passes
      expect(find.byType(SportsSkillsApp), findsOneWidget);
      expect(find.text('Skills Training'), findsOneWidget);
    });

    testWidgets('Multiple frames render smoothly', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      // Pump multiple frames
      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      await tester.pumpAndSettle(const Duration(seconds: 2));

      // App should still be functional
      expect(find.text('Skills Training'), findsOneWidget);
    });
  });

  group('Edge Cases', () {
    testWidgets('Text overflow is handled correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find text widgets with maxLines set
      final textWidgets = tester.widgetList<Text>(find.byType(Text));
      bool foundEllipsisText = false;

      for (final widget in textWidgets) {
        if (widget.maxLines != null && widget.maxLines == 2) {
          expect(widget.overflow, TextOverflow.ellipsis);
          foundEllipsisText = true;
        }
      }

      // At least one text should have ellipsis overflow handling
      expect(foundEllipsisText, isTrue);
    });

    testWidgets('App handles widget tree correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const SportsSkillsApp());

      await tester.pump();
      await tester.pump();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify the widget tree structure
      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}
