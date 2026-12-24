sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

final class FailureResult<T> extends Result<T> {
  final AppFailure failure;
  const FailureResult(this.failure);
}

class AppFailure {
  final String code;
  final String messageEn;
  final String messageAr;

  const AppFailure({
    required this.code,
    required this.messageEn,
    required this.messageAr,
  });

  String localized(String languageCode) =>
      languageCode == 'ar' ? messageAr : messageEn;
}
