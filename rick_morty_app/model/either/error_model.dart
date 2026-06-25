class ErrorModel {
  ErrorModel({
    required this.statusCode,
    this.userMessage = '',
    this.userMessageSub = '',
    this.errorMessage = '',
    this.exception,
  });

  final String? userMessage;
  final String? userMessageSub;
  final String? errorMessage;
  final String statusCode;
  final Exception? exception;

  Map<String, dynamic> toJson() => {
    'userMessage': userMessage,
    'userMessageSub': userMessageSub,
    'errorMessage': errorMessage,
    'statusCode': statusCode,
    'exception': exception,
  };
}
