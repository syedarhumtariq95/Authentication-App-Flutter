import 'package:flutter_test/flutter_test.dart';
import 'package:authentication/main.dart';
import 'package:authentication/src/repository/auth_repository.dart';
import 'package:authentication/src/services/auth_provider.dart';

void main() {
  testWidgets('MyApp loads without error', (WidgetTester tester) async {

    final authRepository = AuthRepository(authProvider: AuthProvider());



    await tester.pumpWidget(
      MyApp(
        authRepository: authRepository,

      ),
    );

    // Wait for any async operations (like Firebase initialization)
    await tester.pumpAndSettle();

    // Example test: Check if LoginScreen is shown
    expect(find.text('Login'), findsOneWidget);
  });
}
