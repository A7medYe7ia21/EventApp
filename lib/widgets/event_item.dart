import 'package:event/app_theme.dart';
import 'package:event/create_event_screen.dart';
import 'package:event/detalis_event_screen.dart';

import 'package:event/models/event_model.dart';
import 'package:event/providers/events_provider.dart';
import 'package:event/providers/settings_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  EventModel event;
  EventItem(this.event);
  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context);
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    bool isFavourite = userProvider.checkIsFavEvents(event.id);
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          DetalisEventScreen.routeName,
          arguments: event,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: settingsProvider.isDark
              ? BoxBorder.all(color: AppTheme.primary)
              : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/${event.category.imageName}.png",
                height: screenSize.height * 0.23,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: settingsProvider.isDark
                    ? AppTheme.backgroundDark
                    : AppTheme.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    "${event.dateTime.day}",
                    style: textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  Text(
                    DateFormat("MMM").format(event.dateTime),
                    style: textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 8,
              width: screenSize.width - 32,
              child: Container(
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: settingsProvider.isDark
                      ? AppTheme.backgroundDark
                      : AppTheme.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        style: textTheme.titleSmall!.copyWith(
                          color: settingsProvider.isDark
                              ? AppTheme.white
                              : AppTheme.black,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        if (isFavourite) {
                          userProvider.removeEventFromFav(event.id);
                          Provider.of<EventsProvider>(
                            //عشان لما شلها من اللف تاب نفسيها
                            context,
                            listen: false,
                          ).filterFavouriteEvents(
                            userProvider.currrentUser!.favouriteEventsIds,
                          );
                        } else {
                          userProvider.addEventToFav(event.id);
                        }
                      },
                      child: Icon(
                        isFavourite
                            ? Icons.favorite_rounded
                            : Icons.favorite_outline,
                        size: 24,

                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
