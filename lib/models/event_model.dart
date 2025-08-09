import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/models/category_model.dart';

class EventModel {
  String id;
  String userid;
  CategoryModel category;
  String title;
  String description;
  DateTime dateTime;
  EventModel({
    this.id = '',
    required this.userid,
    required this.category,
    required this.title,
    required this.description,
    required this.dateTime,
  });
  EventModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        userid: json['userId'],
        category: CategoryModel.category.firstWhere(
          (category) => category.id == json['categoryId'],
        ),
        title: json['title'],
        description: json['description'],
        dateTime: (json['timestamp'] as Timestamp).toDate(),
      );
  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userid,
    'categoryId': category.id,
    'title': title,
    'description': description,
    'timestamp': Timestamp.fromDate(
      dateTime,
    ), //عشان اقدر ابعت للفير بيز او الفاير استور "عشان يفهم يعني "
  };
}
