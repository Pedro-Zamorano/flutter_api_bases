import 'package:demo_app_home/features/rick_morty_app/model/either/error_model.dart';

class Either<T> {
  Either.right(T value) {
    _left = null;
    _right = value;
  }

  Either.left(ErrorModel error) {
    _left = error;
    _right = null;
  }

  ErrorModel? _left;
  T? _right;

  ErrorModel? get left => _left;
  T? get right => _right;

  bool isLeft() {
    if (_left != null && _right == null) {
      return true;
    }
    return false;
  }

  bool isRight() {
    if (_right != null && _left == null) {
      return true;
    }
    return false;
  }
}
