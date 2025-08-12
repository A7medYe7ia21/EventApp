// ignore_for_file: unnecessary_null_comparison

import 'package:event/app_theme.dart';
import 'package:event/firebase_service.dart';
import 'package:event/home_screen.dart';
import 'package:event/models/category_model.dart';
import 'package:event/models/event_model.dart';
import 'package:event/providers/events_provider.dart';
import 'package:event/providers/settings_provider.dart';
import 'package:event/tabs/home/tab_item.dart';
import 'package:event/ui_utlis.dart';
import 'package:event/widgets/default_elevated_buttom.dart';
import 'package:event/widgets/default_text_from_filed.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DetalisEventScreen extends StatefulWidget {
  static String routeName = '/DetalisEventScreen';

  @override
  State<DetalisEventScreen> createState() => _DetalisEventScreenState();
}

class _DetalisEventScreenState extends State<DetalisEventScreen> {
  late EventModel event;
  int currentIndex = 0;
  CategoryModel selectedCategory = CategoryModel.category.first;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  DateFormat dateFormat = DateFormat('d/M/yyyy'); //package intl

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;

    event = args as EventModel;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundLight,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Event Details",
              style: TextStyle(
                color: AppTheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(width: 60),
            IconButton(
              icon: Icon(Icons.edit, color: AppTheme.primary, size: 24),
              onPressed: () {},
            ),

            IconButton(
              icon: Icon(Icons.delete, color: AppTheme.red, size: 24),
              onPressed: deleteEvent,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "assets/${event.category.imageName}.png",
                  height: MediaQuery.sizeOf(context).height * 0.23,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Title',
                style: textTheme.titleMedium?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                event.title,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Description',
                style: textTheme.titleMedium?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                event.description,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
              SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.backgroundLight,
                  border: Border.all(color: AppTheme.primary),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withAlpha(5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.all(8),
                      title: Row(
                        children: [
                          Expanded(
                            child: Center(
                              child: Text(
                                "Event Details",
                                style: TextStyle(
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: AppTheme.primary, size: 24),
                                onPressed: () {},
                              ),
                              SizedBox(width: 8),
                              IconButton(
                                icon: Icon(Icons.delete, color: AppTheme.red, size: 24),
                                onPressed: deleteEvent,
                              ),
                            ],
                          ),
                        ],
                      ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> deleteEvent() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (event.id.trim().isNotEmpty) {
      if (userId == event.userid) {
        try {
          await FirebaseService.getEventscollection().doc(event.id).delete();
          if (mounted) {
            final eventsProvider = Provider.of<EventsProvider>(
              context,
              listen: false,
            );
            await eventsProvider.getEvents();
          }
          Navigator.of(context).pop();
          UiUtlis.showSuccessMessage("Event deleted successfully");
        } catch (error) {
          UiUtlis.showErrorMessage(
            "Failed to delete event: ${error.toString()}",
          );
        }
      } else {
        UiUtlis.showErrorMessage("You are not allowed to delete this event");
      }
    } else {
      UiUtlis.showErrorMessage(
        "Event ID is missing, can't delete event. Value: ${event.id}",
      );
    }
  }
}
