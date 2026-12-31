enum AsyncStatus { idle, loading, success, error }

/// Generic wrapper for asynchronous UI/data operations.
class AsyncState<T> {
  const AsyncState._({
    required this.status,
    this.data,
    this.errorMessage,
  });

  const AsyncState.idle({T? data}) : this._(status: AsyncStatus.idle, data: data);
  const AsyncState.loading({T? data}) : this._(status: AsyncStatus.loading, data: data);
  const AsyncState.success(T data) : this._(status: AsyncStatus.success, data: data);
  const AsyncState.error(String message, {T? data})
      : this._(status: AsyncStatus.error, errorMessage: message, data: data);

  final AsyncStatus status;
  final T? data;
  final String? errorMessage;

  bool get isLoading => status == AsyncStatus.loading;
  bool get hasError => status == AsyncStatus.error;
  bool get hasData => data != null;
}
