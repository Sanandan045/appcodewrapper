class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;

  ApiResponse.success(this.data) : success = true, message = null;

  ApiResponse.failure(this.message) : success = false, data = null;
}
