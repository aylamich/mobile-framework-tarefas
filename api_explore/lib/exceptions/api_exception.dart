/// Exceção lançada quando algo dá errado ao conversar com uma API.
///
/// Guardar uma mensagem amigável separada do erro técnico original
/// ([cause]) permite mostrar algo compreensível na tela sem perder
/// o detalhe útil pra debugar depois, se precisar.
class ApiException implements Exception {
  final String message;
  final Object? cause;

  const ApiException(this.message, [this.cause]);

  @override
  String toString() => 'ApiException: $message';
}
