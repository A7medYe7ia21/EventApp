import 'package:event/firebase_service.dart';
import 'package:event/models/user_model.dart';
import 'package:flutter/cupertino.dart';

class UserProvider with ChangeNotifier {
  UserModel? currrentUser;
  void updateCurrentUser(UserModel? user) {
    currrentUser = user;
    notifyListeners();
  }

  bool checkIsFavEvents(String eventId) {
    return currrentUser!.favouriteEventsIds.contains(eventId);
  }

  void addEventToFav(String eventId) {
    FirebaseService.addEventsToFavorites(eventId);
    currrentUser!.favouriteEventsIds.add(eventId);
    notifyListeners();
  }

  void removeEventFromFav(String eventId) {
    FirebaseService.removeEventsFromFavorites(eventId);
    currrentUser!.favouriteEventsIds.remove(eventId);
    notifyListeners();
  }
}
