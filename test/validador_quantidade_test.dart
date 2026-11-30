import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_qr/validador_quantidade.dart';

void main() {
  group('ValidadorQuantidade - Issue #6', () {
    test('deve aceitar quantidade zero ou positiva', () {
      expect(ValidadorQuantidade.validar(0), isTrue);
      expect(ValidadorQuantidade.validar(5), isTrue);
    });

    test('deve recusar quantidade negativa lançando ArgumentError', () {
      expect(
        () => ValidadorQuantidade.validar(-1),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}