import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/models/event_model.dart';
import 'package:event/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseService {
  static CollectionReference<EventModel> getEventscollection() =>
      FirebaseFirestore.instance
          .collection("events")
          .withConverter<EventModel>(
            fromFirestore: (docSnapshot, _) =>
                EventModel.fromJson(docSnapshot.data()!),
            toFirestore: (event, _) => event.toJson(),
          );
  static CollectionReference<UserModel> getUserscollection() =>
      FirebaseFirestore.instance
          .collection("users")
          .withConverter<UserModel>(
            fromFirestore: (docSnapshot, _) =>
                UserModel.fromJson(docSnapshot.data()!),
            toFirestore: (user, _) => user.toJson(),
          );
  static Future<void> createEvent(EventModel event) {
    CollectionReference<EventModel> eventsCollection = getEventscollection();
    DocumentReference<EventModel> doc = eventsCollection.doc();
    event.id = doc.id;
    return doc.set(event);
  }

  static Future<List<EventModel>> getEvents() async {
    CollectionReference<EventModel> eventsCollection = getEventscollection();
    QuerySnapshot<EventModel> querySnapshot = await eventsCollection
        .orderBy('timestamp')
        .get();

    return querySnapshot.docs.map((dosSnapshot) => dosSnapshot.data()).toList();
  }

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    UserModel user = UserModel(
      name: name,
      email: email,
      id: credential.user!.uid,
      favouriteEventsIds: [],
    );

    CollectionReference<UserModel> usersCollection = getUserscollection();
    await usersCollection.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);

    CollectionReference<UserModel> usersCollection = getUserscollection();
    DocumentSnapshot<UserModel> docSnaoshot = await usersCollection
        .doc(credential.user!.uid)
        .get();
    return docSnaoshot.data()!;
  }

  static Future<void> logout() => FirebaseAuth.instance.signOut();

  static Future<void> addEventsToFavorites(String eventId) async {
    CollectionReference<UserModel> usersCollection = getUserscollection();
    DocumentReference<UserModel> userDoc = usersCollection.doc(
      FirebaseAuth.instance.currentUser!.uid,
    );
    userDoc.update({
      'favouriteEventsIds': FieldValue.arrayUnion([eventId]),
    });
  }

  static Future<void> removeEventsFromFavorites(String eventId) async {
    CollectionReference<UserModel> usersCollection = getUserscollection();
    DocumentReference<UserModel> userDoc = usersCollection.doc(
      FirebaseAuth.instance.currentUser!.uid,
    );
    userDoc.update({
      'favouriteEventsIds': FieldValue.arrayRemove([eventId]),
    });
  }
}
