class SysCurrent {
  static String? _token;
  static String? _username;
  static int? _userId;

  static String? get token => _token;
  static String? get username => _username;
  static int? get userId => _userId;

  static set token(String token) => _token = token;
  static set username(String username) => _username = username;
  static set userId(int userId) => _userId = userId;

  static void clearData() {
    _token = null;
    _username = null;
    _userId = null;
  }
}
