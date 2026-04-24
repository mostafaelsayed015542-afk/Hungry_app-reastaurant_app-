class ApiError {
  final String messages;
  final int ?statuscode;
  ApiError({required this.messages, this.statuscode});

  String toString() {
    return messages;
  }
}
