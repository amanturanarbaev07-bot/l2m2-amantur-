import 'package:l2m2/models/user.dart';

class Auth {
  static final List<User> users = [];

  static User? current;

  static register(User user) {
    for (var u in users) {
      if (user.email == u.email) {
        return false;
      }
    }
    users.add(user);
    current = user;
    return true;
  }

  static bool login(String email, String password) {
    for (var u in users) {
      if (u.email == email && u.password == password) {
        current = u;
        return true;
      }
    }
    return false;
  }

  static void logout() {
    current = null;
  }
}
