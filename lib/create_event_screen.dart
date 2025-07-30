import 'package:event/app_theme.dart';
import 'package:event/models/category_model.dart';
import 'package:event/tabs/home/tab_item.dart';
import 'package:event/widgets/default_elevated_buttom.dart';
import 'package:event/widgets/default_text_from_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateEventScreen extends StatefulWidget {
  static String routeName = '/create-event';

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int currentIndex = 0;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text("Create Event")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: Image.asset(
                "assets/sport.png",
                height: MediaQuery.sizeOf(context).height * 0.23,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),

          DefaultTabController(
            length: CategoryModel.category.length,

            child: TabBar(
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorColor: Colors.transparent,
              tabAlignment: TabAlignment.start,
              labelPadding: EdgeInsets.only(right: 10),
              padding: EdgeInsets.only(left: 16),
              tabs: CategoryModel.category
                  .map(
                    (category) => TabItem(
                      icon: category.icon,
                      isSelected:
                          currentIndex ==
                          CategoryModel.category.indexOf(category),
                      label: category.name,
                      selectedForegroundColor: AppTheme.white,
                      selectedbackgroundColor: AppTheme.primary,
                      unselectedForegroundColor: AppTheme.primary,
                    ),
                  )
                  .toList(),
              onTap: (index) {
                if (currentIndex == index) return;
                currentIndex = index;
                setState(() {});
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.all(16),

            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Title", style: textTheme.titleMedium),
                  SizedBox(height: 8),
                  DefaultTextFromFiled(
                    hintText: "Event Titlt",
                    preFixIconImageName: "title",
                    controller: titleController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Title can not be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 8),
                  Text("Description", style: textTheme.titleMedium),
                  DefaultTextFromFiled(
                    hintText: "Event Description",
                    controller: descriptionController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Description can not be empty";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset("assets/icons/date.svg"),
                      SizedBox(width: 10),
                      Text("Event Date", style: textTheme.titleMedium),
                      Spacer(),
                      InkWell(
                        onTap: () async {
                          DateTime? date = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(Duration(days: 365)),
                            initialEntryMode: DatePickerEntryMode.calendarOnly,
                          );
                        },
                        child: Text(
                          "Select Date",
                          style: textTheme.titleMedium!.copyWith(
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset("assets/icons/time.svg"),
                      SizedBox(width: 10),
                      Text("Event time", style: textTheme.titleMedium),
                      Spacer(),
                      InkWell(
                        onTap: () async {
                          TimeOfDay? time = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                        },
                        child: Text(
                          "Choose Time",
                          style: textTheme.titleMedium!.copyWith(
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  DefaultElevatedButtom(
                    label: "Add Event",
                    onPressed: createEvent,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void createEvent() {
    if (formKey.currentState!.validate()) {}
  }
}
