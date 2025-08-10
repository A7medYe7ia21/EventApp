import 'package:event/models/user_model.dart';
import 'package:flutter/cupertino.dart';

class UserProvider with ChangeNotifier {
  UserModel? currrentUser;
  void updateCurrentUser(UserModel? user) {
    currrentUser = user;
    notifyListeners();
  }
}
