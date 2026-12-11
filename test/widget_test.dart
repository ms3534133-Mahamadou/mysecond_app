import 'package:flutter_test/flutter_test.dart';
import 'package:mysecond_app/main.dart';

void main() {
  testWidgets('Test de la page de connexion', (WidgetTester tester) async {

    await tester.pumpWidget(const MonApplication());

    expect(find.text('Connexion'), findsOneWidget);
    expect(find.text('Envoyer'), findsOneWidget);
    expect(find.text('Numéro de téléphone'), findsOneWidget);

  });
}