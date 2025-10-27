class RemoteNotAvailableException implements Exception {
  final String message;
  RemoteNotAvailableException([
    this.message = 'Remote datasource not available yet',
  ]);
  @override
  String toString() => message;
}
