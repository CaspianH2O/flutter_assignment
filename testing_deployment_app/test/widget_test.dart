import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_deployment_app/login_screen.dart';

void main() {
  testWidgets('Login screen has email and password fields', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Show error when email is empty', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    await tester.tap(find.text('Login'));
    await tester.pump();
    
    expect(find.text('Please enter email'), findsOneWidget);
  });

  testWidgets('Show error for invalid email format', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    await tester.enterText(find.byType(TextFormField).first, 'invalid-email');
    await tester.tap(find.text('Login'));
    await tester.pump();
    
    expect(find.text('Enter a valid email'), findsOneWidget);
  });

  testWidgets('Show error for short password', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    await tester.enterText(find.byType(TextFormField).last, '123');
    await tester.tap(find.text('Login'));
    await tester.pump();
    
    expect(find.text('Password must be 6+ characters'), findsOneWidget);
  });

  testWidgets('Show loading indicator during login', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    
    await tester.enterText(find.byType(TextFormField).first, 'test@example.com');
    await tester.enterText(find.byType(TextFormField).last, 'password123');
    await tester.tap(find.text('Login'));
    await tester.pump();
    
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Login successful!'), findsOneWidget);
  });
}