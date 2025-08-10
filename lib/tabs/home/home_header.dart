import 'package:event/app_theme.dart';
import 'package:event/providers/events_provider.dart';
import 'package:event/providers/settings_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/tabs/home/tab_item.dart';
import 'package:event/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatefulWidget {
  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int curreentIndex = 0;
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    EventsProvider eventsProvider = Provider.of<EventsProvider>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.only(left: 16, bottom: 16),
      decoration: BoxDecoration(
        color: settingsProvider.isDark
            ? AppTheme.backgroundDark
            : AppTheme.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back ✨", style: textTheme.titleSmall),
            Text(
              Provider.of<UserProvider>(context).currrentUser!.name,
              style: textTheme.headlineSmall,
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: CategoryModel.category.length + 1,
              child: TabBar(
                isScrollable: true,
                //الخطين اللي بيظهروا
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                //
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 10),

                onTap: (index) {
                  if (curreentIndex == index) return;
                  curreentIndex = index;
                  CategoryModel? selectedCategory =
                      curreentIndex ==
                          0 ////حنه allllll
                      ? null
                      : CategoryModel.category[curreentIndex - 1];
                  eventsProvider.filterEvents(selectedCategory);
                  setState(() {});
                },

                tabs: [
                  TabItem(
                    icon: Icons.ac_unit,
                    isSelected: curreentIndex == 0,
                    label: "All",
                    selectedForegroundColor: settingsProvider.isDark
                        ? AppTheme.white
                        : AppTheme.primary,
                    selectedbackgroundColor: settingsProvider.isDark
                        ? AppTheme.primary
                        : AppTheme.white,
                    unselectedForegroundColor: AppTheme.white,
                  ),
                  ...CategoryModel
                      .category //  الثلاث نقطه دول اسمهم اسبريت اوبيراتور دي لو انا عاوز العناصر اللي جوه اللسته من غير اللست نفسها
                      .map(
                        (category) => TabItem(
                          icon: category.icon,
                          isSelected:
                              curreentIndex ==
                              CategoryModel.category.indexOf(category) + 1,
                          label: category.name,
                          selectedForegroundColor: settingsProvider.isDark
                              ? AppTheme.white
                              : AppTheme.primary,
                          selectedbackgroundColor: settingsProvider.isDark
                              ? AppTheme.primary
                              : AppTheme.white,
                          unselectedForegroundColor: AppTheme.white,
                        ),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
