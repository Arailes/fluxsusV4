import 'package:flutter_test/flutter_test.dart';
import 'package:fluxsus/core/logic/engines/renal_engine.dart';

void main() {
  group('RenalEngine', () {
    group('calculateGFR', () {
      test('Calcula GFR corretamente para homem', () {
        // Valores de teste
        final gfr = RenalEngine.calculateGFR(
          creatinine: 1.0,
          age: 50,
          isFemale: false,
          isBlack: false,
        );

        // Verificar se o resultado é razoável (entre 60-90 para este caso)
        expect(gfr, greaterThan(50));
        expect(gfr, lessThan(100));
      });

      test('Calcula GFR corretamente para mulher', () {
        final gfr = RenalEngine.calculateGFR(
          creatinine: 0.9,
          age: 45,
          isFemale: true,
          isBlack: false,
        );

        expect(gfr, greaterThan(50));
        expect(gfr, lessThan(100));
      });

      test('Retorna GFR maior para creatinina menor', () {
        final gfr1 = RenalEngine.calculateGFR(
          creatinine: 1.0,
          age: 50,
          isFemale: false,
          isBlack: false,
        );

        final gfr2 = RenalEngine.calculateGFR(
          creatinine: 2.0,
          age: 50,
          isFemale: false,
          isBlack: false,
        );

        expect(gfr1, greaterThan(gfr2));
      });

      test('Retorna GFR menor para idade maior', () {
        final gfr1 = RenalEngine.calculateGFR(
          creatinine: 1.0,
          age: 30,
          isFemale: false,
          isBlack: false,
        );

        final gfr2 = RenalEngine.calculateGFR(
          creatinine: 1.0,
          age: 70,
          isFemale: false,
          isBlack: false,
        );

        expect(gfr1, greaterThan(gfr2));
      });
    });

    group('classifyKidneyFunction', () {
      test('Classifica G1 corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(95),
          equals('G1 - Normal/Aumentado'),
        );
      });

      test('Classifica G2 corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(75),
          equals('G2 - Levemente Diminuído'),
        );
      });

      test('Classifica G3a corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(50),
          equals('G3a - Leve a Moderado'),
        );
      });

      test('Classifica G3b corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(35),
          equals('G3b - Moderado a Severo'),
        );
      });

      test('Classifica G4 corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(20),
          equals('G4 - Severamente Diminuído'),
        );
      });

      test('Classifica G5 corretamente', () {
        expect(
          RenalEngine.classifyKidneyFunction(10),
          equals('G5 - Falência Renal'),
        );
      });
    });

    group('calculateSUSSavings', () {
      test('Calcula economia corretamente para G1', () {
        // G1: 15 reais/dia * 30 dias * 40% = 180 reais
        final savings = RenalEngine.calculateSUSSavings(gfr: 95, daysMonitored: 30);
        expect(savings, equals(180.0));
      });

      test('Calcula economia corretamente para G5', () {
        // G5: 300 reais/dia * 30 dias * 40% = 3600 reais
        final savings = RenalEngine.calculateSUSSavings(gfr: 10, daysMonitored: 30);
        expect(savings, equals(3600.0));
      });

      test('Economia aumenta com mais dias monitorados', () {
        final savings30 =
            RenalEngine.calculateSUSSavings(gfr: 50, daysMonitored: 30);
        final savings60 =
            RenalEngine.calculateSUSSavings(gfr: 50, daysMonitored: 60);

        expect(savings60, greaterThan(savings30));
      });
    });
  });
}
