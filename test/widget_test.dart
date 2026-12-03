import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pokemonapi/main.dart';
import 'package:pokemonapi/providers/personajes_provider.dart';

void main() {
  testWidgets('Verificar pantalla principal', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PersonajesProvider(),
        child: const DragonBallApp(),
      ),
    );

    expect(find.text('Dragon Ball'), findsOneWidget);

    expect(find.byType(TextField), findsOneWidget);

    expect(find.text('Guerreros'), findsOneWidget);

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
