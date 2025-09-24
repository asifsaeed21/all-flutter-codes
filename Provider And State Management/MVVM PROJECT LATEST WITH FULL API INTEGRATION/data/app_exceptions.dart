class AppException implements Exception
{
  final _message;
  final _preifx;
  AppException([this._message , this._preifx]);
  String toString(){
    return '$_preifx$_message';
  }
}
// Add this to your existing app_exceptions.dart
class NotFoundException implements Exception {
  final String message;
  NotFoundException(this.message);

  @override
  String toString() => message;
}
class FetchDataException extends AppException
{
  FetchDataException([String? message]) : super(message , 'Error During Communication');   // Jb loading mei time lg jaay thora
}

class BadRequestException extends AppException
{
  BadRequestException([String? message]) : super(message , 'Invalid Request sent to the server');   // Jb server pu url exist na kry
}
// server mei tokens ky through data check krty hainn ky user ki email aur password ha ya nhi aur kia kia user access kr skta ha
class UnAuthorizedException extends AppException
{
  UnAuthorizedException([String? message]) : super(message , 'UnAuthorized Request sent to the server');   // Jb server pu url exist na kry
}

class InvalidInputException extends AppException
{
  InvalidInputException([String? message]) : super(message , 'UnAuthorized Request sent to the server');   // Jb server pu url exist na kry
}