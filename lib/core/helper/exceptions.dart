class GeneralException implements Exception {
  final String message;

  const GeneralException({required this.message});

  @override
  String toString() => message;
}

class ServerException implements Exception {
  final String message;

  const ServerException({required this.message});

  @override
  String toString() => message;
}

class StatusCodeException implements Exception {
  final String message;

  const StatusCodeException({required this.message});

  @override
  String toString() => message;
}

class EmptyException implements Exception {
  final String message;

  const EmptyException({required this.message});

  @override
  String toString() => message;
}
