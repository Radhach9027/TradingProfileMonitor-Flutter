abstract class DataState<T> {
  const DataState();
}

class DataSuccess<T> extends DataState<T> {
  final T data;
  const DataSuccess(this.data);
}

class DataFailure<T> extends DataState<T> {
  final String error;
  const DataFailure(this.error);
}
