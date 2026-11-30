class ValidadorQuantidade {
  static bool validar(int quantidade) {
    if (quantidade < 0) {
      throw ArgumentError('A quantidade não pode ser negativa.');
    }
    return true;
  }
}