
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_flow/main.dart';

void main() {
  testWidgets('CampusFlow dashboard displays correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusFlowApp());

    expect(find.text('CampusFlow'), findsOneWidget);
    expect(find.text('Bonjour Salah Eddine !'), findsOneWidget);
    expect(find.text('Voici votre journée'), findsOneWidget);

    expect(find.text('Agenda'), findsOneWidget);
    expect(find.text('Mes tâches'), findsOneWidget);
    expect(find.text('Espaces d’étude'), findsOneWidget);
    expect(find.text('Ressources'), findsOneWidget);
  });
}