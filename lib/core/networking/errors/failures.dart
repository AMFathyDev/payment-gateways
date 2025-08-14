abstract class Failure {
  final String errMessage;
  Failure({required this.errMessage});
}

class SeverFailure extends Failure {
  SeverFailure({required super.errMessage});
}
